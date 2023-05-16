From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] minimal-bootstrap: Parallelize + separate compilers & libs
Date: Tue, 16 May 2023 04:20:13 +0000
Message-ID: <231894.rc1194588586@nixpkgs.nixlore.dev>
In-Reply-To: <231894.rc1194471381@nixpkgs.nixlore.dev>
References: <231894@nixpkgs.nixlore.dev> <231894.rc1194471381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231894#discussion_r1194588586
X-GitHub-Login: Ericson2314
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

Mmm, I sort of think perhaps then we should use less `with` not less `self.` :D
