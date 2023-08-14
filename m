From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: cross: updateAutotoolsGnuConfigScriptsHook unconditionally
Date: Mon, 14 Aug 2023 12:22:24 +0000
Message-ID: <249071.rc1293389864@nixpkgs.nixlore.dev>
In-Reply-To: <249071.patch.bc21130fd0d8@nixpkgs.nixlore.dev>
References: <249071@nixpkgs.nixlore.dev> <249071.patch.bc21130fd0d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249071#discussion_r1293389864
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -79,11 +79,7 @@ in lib.init bootStages ++ [
> [...]
>               (hostPlatform.isLinux && !buildPlatform.isLinux)
>               [ buildPackages.patchelf ]
> -        ++ lib.optional
> -             (let f = p: !p.isx86 || builtins.elem p.libc [ "musl" "wasilibc" "relibc" ] || p.isiOS || p.isGenode;
> -               in f hostPlatform && !(f buildPlatform) )
> -             buildPackages.updateAutotoolsGnuConfigScriptsHook
> -        ;
> +        ++ [ buildPackages.updateAutotoolsGnuConfigScriptsHook ];

```suggestion
        ;
```
