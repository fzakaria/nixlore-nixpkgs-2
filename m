From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsm-client: 8.1.14.0 -> 8.1.15.0 & fix patching rpath with autoPatchelf
Date: Mon, 25 Jul 2022 22:03:18 +0000
Message-ID: <172372.c1194687183@nixpkgs.nixlore.dev>
In-Reply-To: <172372@nixpkgs.nixlore.dev>
References: <172372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172372#issuecomment-1194687183
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Yarny0 I found the culprit. This is indeed a bug I introduced with a premature and eager optimisation:

```
$ ls -d /nix/store/hlspqq7fw29jq7lw672hfvw1djf1yi77-tsm-client-8.1.14.0-unwrapped/lib/libtsmxerces-depdom.so.28
lrwxrwxrwx 1 root root 62  1 jan  1970 /nix/store/hlspqq7fw29jq7lw672hfvw1djf1yi77-tsm-client-8.1.14.0-unwrapped/lib/libtsmxerces-depdom.so.28 -> ../opt/tivoli/tsm/client/api/bin64/libtsmxerces-depdom.so.28.0
```

Because there are sometimes a lot of symlinks, I resolve all the symlinks to add the folder of the final target to the RPATH. But in this case, the symlink does not reference a path with the same name (`libtsmxerces-depdom.so.28 -> ...../libtsmxerces-depdom.so.28.0`) and the final target folder does not contain the required name, which makes ld fail. This works in most cases, because the convention is usually to symlink different names inside the same folder. (`lib/libfoo.so.4 -> lib/libfoo.so.4.1`).

A quick fix could be

```diff
diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
index 861d772698d..6e8aaefc3d9 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.py
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.py
@@ -130,7 +130,14 @@ def populate_cache(initial: List[Path], recursive: bool =False) -> None:
             if not path.is_file():
                 continue
 
+            # As an optimisation, resolve the symlinks here, as the target is unique
+            # XXX: (layus, 2022-07-25) is this really an optimisation in all cases ?
+            # It could make the rpath bigger or break the fragile precedence of $out.
             resolved = path.resolve()
+            # Do not use resolved paths when names do not match
+            if resolved.name != path.name:
+                resolved = path
+
             try:
                 with open_elf(path) as elf:
                     osabi = get_osabi(elf)
```

but, as you can see, I now question the usefulness of that optimization. Maybe it is wiser to just drop it.
