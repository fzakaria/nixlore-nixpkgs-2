From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] minimal-bootstrap: Parallelize + separate compilers & libs
Date: Tue, 16 May 2023 00:16:24 +0000
Message-ID: <231894.rc1194471381@nixpkgs.nixlore.dev>
In-Reply-To: <231894.patch.23f849f49d98@nixpkgs.nixlore.dev>
References: <231894@nixpkgs.nixlore.dev> <231894.patch.23f849f49d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231894#discussion_r1194471381
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
> @@ -20,7 +20,9 @@ lib.makeScope
>      mes = callPackage ./mes { };
>      mes-libc = callPackage ./mes/libc.nix { };
>  
> -    inherit (callPackage ./stage0-posix { }) kaem m2libc mescc-tools mescc-tools-extra;
> +    stage0-posix = callPackage ./stage0-posix { };
> +
> +    inherit (self.stage0-posix) kaem m2libc mescc-tools mescc-tools-extra;

`self` not needed as this scope has `with self;`
