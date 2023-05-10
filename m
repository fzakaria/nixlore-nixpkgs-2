From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap.gnumake: init at 4.4.1
Date: Wed, 10 May 2023 12:38:57 +0000
Message-ID: <231019.rc1189849006@nixpkgs.nixlore.dev>
In-Reply-To: <231019.patch.000a6a670f0b@nixpkgs.nixlore.dev>
References: <231019@nixpkgs.nixlore.dev> <231019.patch.000a6a670f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231019#discussion_r1189849006
X-GitHub-Login: SuperSandro2000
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

```suggestion
    inherit (callPackages ./stage0-posix { }) kaem m2libc mescc-tools mescc-tools-extra;
```
I am not sure what the difference is here but that is what I would have expected
