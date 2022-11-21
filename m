From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Mon, 21 Nov 2022 10:41:39 +0000
Message-ID: <189977.rc1027848117@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1011802176@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1011802176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1027848117
X-GitHub-Login: stephank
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

I added a `sources.nix` that contains all fetch derviations, and all packages now refer to it.
