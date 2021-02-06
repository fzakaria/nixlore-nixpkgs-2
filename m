From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypoint: 0.2.0 -> 0.2.1
Date: Sat, 06 Feb 2021 15:57:30 +0000
Message-ID: <112148.rc571451480@nixpkgs.nixlore.dev>
In-Reply-To: <112148.rc571439958@nixpkgs.nixlore.dev>
References: <112148@nixpkgs.nixlore.dev> <112148.rc571439958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112148#discussion_r571451480
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/waypoint/default.nix b/pkgs/applications/networking/cluster/waypoint/default.nix
> @@ -1,46 +1,59 @@
> [...]
>    installPhase = ''
> -    mkdir -p $out/bin
> -    mv waypoint{,-entrypoint} $out/bin/
> +    install -D waypoint $out/bin/waypoint
>    '';
>  
> +  dontPatchELF = true;
> +  dontPatchShebangs = true;

With:
```
λ nix-build -A waypoint
this derivation will be built:
  /nix/store/mblanxb2j1lgcwx6z2yzamlj3irn5ynp-waypoint-0.2.1.drv
...
post-installation fixup
strip is /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8n97lldddgl4aj3gvgh1h552px1vaii4-waypoint-0.2.1/bin
checking for references to /build/ in /nix/store/8n97lldddgl4aj3gvgh1h552px1vaii4-waypoint-0.2.1...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
/nix/store/8n97lldddgl4aj3gvgh1h552px1vaii4-waypoint-0.2.1
```

Without:
```
λ nix-build -A waypoint
this derivation will be built:
  /nix/store/7099x1dmcb27x6pij6wchd9zwa971igh-waypoint-0.2.1.drv
...
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d9bbf4iljcx7q22hk50vkk67fm3395k3-waypoint-0.2.1
shrinking /nix/store/d9bbf4iljcx7q22hk50vkk67fm3395k3-waypoint-0.2.1/bin/waypoint
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
strip is /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d9bbf4iljcx7q22hk50vkk67fm3395k3-waypoint-0.2.1/bin
patching script interpreter paths in /nix/store/d9bbf4iljcx7q22hk50vkk67fm3395k3-waypoint-0.2.1
checking for references to /build/ in /nix/store/d9bbf4iljcx7q22hk50vkk67fm3395k3-waypoint-0.2.1...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
/nix/store/d9bbf4iljcx7q22hk50vkk67fm3395k3-waypoint-0.2.1
```

Without + CGO_ENABLED=1 on the final waypoint bin
(as a note this isn't desirable because the final bin is still 122MB (same as static) but now it also requires glibc)
```
λ nix-build -A waypoint
this derivation will be built:
  /nix/store/4ka4jf15ir9rk0nk4csd0ab2pcxdzb00-waypoint-0.2.1.drv
...
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s7p46m4wi0dmbvr5qwqys3j40sbs5j59-waypoint-0.2.1
shrinking /nix/store/s7p46m4wi0dmbvr5qwqys3j40sbs5j59-waypoint-0.2.1/bin/waypoint
strip is /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s7p46m4wi0dmbvr5qwqys3j40sbs5j59-waypoint-0.2.1/bin
patching script interpreter paths in /nix/store/s7p46m4wi0dmbvr5qwqys3j40sbs5j59-waypoint-0.2.1
checking for references to /build/ in /nix/store/s7p46m4wi0dmbvr5qwqys3j40sbs5j59-waypoint-0.2.1...
/nix/store/s7p46m4wi0dmbvr5qwqys3j40sbs5j59-waypoint-0.2.1
```
