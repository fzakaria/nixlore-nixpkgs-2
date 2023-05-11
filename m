From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap.gnumake: init at 4.4.1
Date: Thu, 11 May 2023 01:43:36 +0000
Message-ID: <231019.rc1190555469@nixpkgs.nixlore.dev>
In-Reply-To: <231019.rc1189849006@nixpkgs.nixlore.dev>
References: <231019@nixpkgs.nixlore.dev> <231019.rc1189849006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231019#discussion_r1190555469
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
> @@ -10,15 +10,21 @@ lib.makeScope
> [...]
> +
> +    ln-boot = callPackage ./ln-boot { };
>  
>      mes = callPackage ./mes { };
>      mes-libc = callPackage ./mes/libc.nix { };
>  
> -    ln-boot = callPackage ./ln-boot { };
> +    inherit (callPackage ./stage0-posix { }) kaem m2libc mescc-tools mescc-tools-extra;

Oh I see what you mean now @SuperSandro2000. I've never noticed the distinction between `callPackage` and `callPackages` before. I looked into it and it seems to stem from something to do with xorg? @Ericson2314 would you be able to clarify? https://github.com/NixOS/nixpkgs/commit/dc214ed99b1de1441a052752616ea1a9f1e1bf64
