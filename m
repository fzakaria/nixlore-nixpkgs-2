From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: fix reboots after 56d7e7492cbf2d61bd570f5b0a8015040e80aae9
Date: Wed, 13 Jan 2021 19:25:21 +0000
Message-ID: <108881.c759666138@nixpkgs.nixlore.dev>
In-Reply-To: <108881@nixpkgs.nixlore.dev>
References: <108881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108881#issuecomment-759666138
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try changing `mountConfig.Options` to `options` and then change the options to be all in a line separated by commas.

However, I'm pretty sure it's just aesthetic. It works fine as-is.

```diff
diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
index c1442311280..66845af2d1f 100644
--- a/nixos/modules/system/boot/tmp.nix
+++ b/nixos/modules/system/boot/tmp.nix
@@ -40,7 +40,7 @@ with lib;
       {
         what = "tmpfs";
         where = "/tmp";
-        mountConfig.Options = [ "mode=1777" "strictatime" "rw" "nosuid" "nodev" "size=50%" ];
+        options = "mode=1777,strictatime,rw,nosuid,nodev,size=50%";
       }
     ];
 
```

EDIT: That works.

```
$ cat result/etc/systemd/system/tmp.mount.d/overrides.conf
[Unit]

[Mount]
Options=mode=1777,strictatime,rw,nosuid,nodev,size=50%
What=tmpfs
Where=/tmp
```

EDIT2: Is the `rw` option necessary?
