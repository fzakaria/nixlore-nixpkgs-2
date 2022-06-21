From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbc: init at 1.09.0 & 1.06-darwin-wip20160505
Date: Tue, 21 Jun 2022 13:17:34 +0000
Message-ID: <178442.rc902607743@nixpkgs.nixlore.dev>
In-Reply-To: <178442.patch.10e296561615@nixpkgs.nixlore.dev>
References: <178442@nixpkgs.nixlore.dev> <178442.patch.10e296561615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178442#discussion_r902607743
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fbc/default.nix b/pkgs/development/compilers/fbc/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fbc";
> +  version = "1.09.0";
> +
> +  src = fetchzip {
> +    url = "https://github.com/freebasic/fbc/releases/download/${version}/FreeBASIC-${version}-source-bootstrap.tar.xz";

Not using `fetchFromGitHub` here because the compiler is written in FreeBASIC itself and needs to be bootstrapped by another fbc installation. Those tarballs provide pre-translated source code so it can be built with just a C compiler / assembler on *some* platforms.

`make bootstrap-minimal` builds a native `fbc` from those files, regular `make` re-translates & re-compiles the final `fbc` with the bootstrapped one.
