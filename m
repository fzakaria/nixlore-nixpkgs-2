From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Tue, 10 Oct 2023 22:16:02 +0000
Message-ID: <251527.rc1353491083@nixpkgs.nixlore.dev>
In-Reply-To: <251527.patch.16ef368cfbf7@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev> <251527.patch.16ef368cfbf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#discussion_r1353491083
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -121,39 +122,28 @@ buildGoModule rec {
> [...]
> -    make ''${tinygoTests[@]} XTENSA=0 ${lib.optionalString stdenv.isDarwin "AVR=0"}
> +    make ''${tinygoTests[@]} XTENSA=0
>    '';
>  
>    installPhase = ''
>      runHook preInstall
>  
> +    rm -rf build/release

Checked again and it doesn't look like this line is necessary. Perhaps it was necessary because I replaced the source directory? I used my existing non-clean tinygo source tree that had an existing build/release directory.
