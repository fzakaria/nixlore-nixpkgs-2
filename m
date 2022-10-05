From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: add required argv0 to wrapper.
Date: Wed, 05 Oct 2022 16:06:56 +0000
Message-ID: <188108.c1268635975@nixpkgs.nixlore.dev>
In-Reply-To: <188108@nixpkgs.nixlore.dev>
References: <188108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188108#issuecomment-1268635975
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry @dawidd6, I should have added another comment here. I ended up getting [this PR](https://github.com/containers/podman/pull/15734) applied upstream. As it's not released yet I've been using a local overlay for it (the filename changed upstream, so I didn't bother with `fetchpatch`):

```nix
self: super:
{
  podman-unwrapped = super.podman-unwrapped.overrideAttrs (old: {
    patches = (old.patches or []) ++ [
      ./add-path.patch
    ];
  });
}
```

With that patch simply being:

```patch
diff --git a/libpod/oci_conmon_linux.go b/libpod/oci_conmon_linux.go
index cb76de72c..261068082 100644
--- a/libpod/oci_conmon_linux.go
+++ b/libpod/oci_conmon_linux.go
@@ -1297,6 +1297,7 @@ func (r *ConmonOCIRuntime) configureConmonEnv(runtimeDir string) []string {
 	if ok {
 		env = append(env, fmt.Sprintf("CONTAINERS_CONF=%s", conf))
 	}
+	env = append(env, fmt.Sprintf("PATH=%s", os.Getenv("PATH")))
 	env = append(env, fmt.Sprintf("XDG_RUNTIME_DIR=%s", runtimeDir))
 	env = append(env, fmt.Sprintf("_CONTAINERS_USERNS_CONFIGURED=%s", os.Getenv("_CONTAINERS_USERNS_CONFIGURED")))
 	env = append(env, fmt.Sprintf("_CONTAINERS_ROOTLESS_UID=%s", os.Getenv("_CONTAINERS_ROOTLESS_UID")))
```
