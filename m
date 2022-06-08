From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Wed, 08 Jun 2022 00:29:59 +0000
Message-ID: <176464.rc891812599@nixpkgs.nixlore.dev>
In-Reply-To: <176464.rc891737424@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.rc891737424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r891812599
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17565,7 +17565,9 @@ with pkgs;
>    gns3-gui = gns3Packages.guiStable;
>    gns3-server = gns3Packages.serverStable;
>  
> -  gobject-introspection = callPackage ../development/libraries/gobject-introspection {
> +  gobject-introspection = if (stdenv.hostPlatform != stdenv.targetPlatform) then callPackage ../development/libraries/gobject-introspection/wrapper.nix { } else gobject-introspection-unwrapped;
> +
> +  gobject-introspection-unwrapped = callPackage ../development/libraries/gobject-introspection {

i don't think it it should be exposed like that, it causes a eval error and its not usable

```
$ nix build ".#pkgsCross.aarch64-multiplatform.gobject-introspection-wrapped"
error: attribute 'gobject-introspection-unwrapped' missing

       at /nix/store/cza07hhvf1n83y9c4ar2dpvx10rbziah-source/pkgs/development/libraries/gobject-introspection/wrapper.nix:25:38:

           24|
           25|       export targetgir="${lib.getDev targetPackages.gobject-introspection-unwrapped}"
             |                                      ^
           26|
(use '--show-trace' to show detailed location information)
```

i've added a comment for how to build it to wrapper.nix
