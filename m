From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Some pkgsCross.mingwW64 fixes
Date: Thu, 19 Jan 2023 15:33:41 +0000
Message-ID: <210877.rc1081444874@nixpkgs.nixlore.dev>
In-Reply-To: <210877.rc1081342316@nixpkgs.nixlore.dev>
References: <210877@nixpkgs.nixlore.dev> <210877.rc1081342316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210877#discussion_r1081444874
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
> @@ -47,14 +47,18 @@ stdenv.mkDerivation rec {
>      sed -i -e "s/\(libgettextsrc_la_LDFLAGS = \)/\\1..\/gnulib-lib\/libxml_rpl.la /" gettext-tools/src/Makefile.in
>    '';
>  
> -  strictDeps = true;
> +  strictDeps = !stdenv.hostPlatform.isMinGW;

bash in buildInputs is to run patchShebangs in the output
