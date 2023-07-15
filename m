From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: deduplicate top-level expressions
Date: Sat, 15 Jul 2023 08:26:32 +0000
Message-ID: <243607.rc1264359660@nixpkgs.nixlore.dev>
In-Reply-To: <243607.patch.c2d1d8b7519b@nixpkgs.nixlore.dev>
References: <243607@nixpkgs.nixlore.dev> <243607.patch.c2d1d8b7519b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243607#discussion_r1264359660
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15411,145 +15411,41 @@ with pkgs;
> [...]
> +          } // lib.optionalAttrs (version == "4.9") {
> +            # Build fails on Darwin with clang
> +            stdenv = if stdenv.isDarwin then gccStdenv else stdenv;
> +          } // lib.optionalAttrs (!(atLeast "6")) {
> +            cloog = if stdenv.isDarwin
> +                    then null
> +                    else if atLeast "4.9" then cloog_0_18_0
> +                    else          /* 4.8 */    cloog;

> gcc49 overrides cloog to v0.18.0, but gcc48 doesn't. Again, very weird, probably somebody meant to override gcc 4.9 and all older versions, not just that one particular version.
