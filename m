From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: 5.1.1 -> 5.2.1
Date: Fri, 06 Jan 2023 18:08:20 +0000
Message-ID: <207478.rc1063665210@nixpkgs.nixlore.dev>
In-Reply-To: <207478.rc1063591864@nixpkgs.nixlore.dev>
References: <207478@nixpkgs.nixlore.dev> <207478.rc1063591864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207478#discussion_r1063665210
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/default.nix b/pkgs/tools/text/gawk/default.nix
> @@ -17,18 +18,26 @@ assert (doCheck && stdenv.isLinux) -> glibcLocales != null;
> [...]
>    # When we do build separate interactive version, it makes sense to always include man.
>    outputs = [ "out" "info" ]
>      ++ lib.optional (!interactive) "man";
>  
> -  nativeBuildInputs = lib.optional (doCheck && stdenv.isLinux) glibcLocales;
> +  nativeBuildInputs = lib.optional (doCheck && stdenv.isLinux) glibcLocales
> +    # no-pma fix
> +    ++ [ autoreconfHook ];

Good point! When I was writing this I mentally tried to make it easy to remove on next update.
