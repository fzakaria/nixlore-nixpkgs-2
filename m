From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Wed, 02 Nov 2022 13:52:27 +0000
Message-ID: <189977.rc1011802176@nixpkgs.nixlore.dev>
In-Reply-To: <189977.patch.a567024b44e9@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.patch.a567024b44e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1011802176
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/sourcekit-lsp/default.nix b/pkgs/development/compilers/swift/sourcekit-lsp/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  # TODO: Find a better way to prevent this conflict.
> +  ncursesInput = if stdenv.isDarwin then ncurses.out else ncurses;
> +in
> +stdenv.mkDerivation rec {
> +  pname = "sourcekit-lsp";
> +
> +  # Releases are made as part of the Swift toolchain, so versions should match.
> +  version = "5.7";

Maybe the version should be defined in a `common.nix` so that updates can't forget to bump all of them?
