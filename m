From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Sat, 08 Jan 2022 18:21:10 +0000
Message-ID: <153665.rc780696196@nixpkgs.nixlore.dev>
In-Reply-To: <153665.rc780645270@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev> <153665.rc780645270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665#discussion_r780696196
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/parallels-guest.nix b/nixos/modules/virtualisation/parallels-guest.nix
> @@ -45,34 +47,36 @@ in
> [...]
> +        Option "NoMTRR"
> +      '';
>      };
>  
>      hardware.opengl.package = prl-tools;
>      hardware.opengl.package32 = pkgs.pkgsi686Linux.linuxPackages.prl-tools.override { libsOnly = true; kernel = null; };
> -    hardware.opengl.setLdLibraryPath = true;
> +    hardware.opengl.extraPackages = [ pkgs.mesa.drivers ];

@abbradar Yes, it works.

```
[nix-shell:~]$ glxinfo | grep OpenGL
OpenGL vendor string: Mesa/X.org
OpenGL renderer string: virgl
OpenGL core profile version string: 4.0 (Core Profile) Mesa 21.3.2
OpenGL core profile shading language version string: 4.00
OpenGL core profile context flags: (none)
OpenGL core profile profile mask: core profile
OpenGL core profile extensions:
OpenGL version string: 3.1 Mesa 21.3.2
OpenGL shading language version string: 1.40
OpenGL context flags: (none)
OpenGL extensions:
OpenGL ES profile version string: OpenGL ES 3.0 Mesa 21.3.2
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.00
OpenGL ES profile extensions:

[nix-shell:~]$ glxinfo | grep rendering
direct rendering: Yes
```

Here is the [derivation](https://github.com/wegank/nixos-config/tree/main/hardware/parallels-unfree) in my configuration.
