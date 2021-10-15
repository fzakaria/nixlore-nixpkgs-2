From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker: patch failing test due to float comparison
Date: Fri, 15 Oct 2021 20:23:26 +0000
Message-ID: <141796.rc730096047@nixpkgs.nixlore.dev>
In-Reply-To: <141796.rc730088345@nixpkgs.nixlore.dev>
References: <141796@nixpkgs.nixlore.dev> <141796.rc730088345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141796#discussion_r730096047
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -44,6 +44,7 @@ stdenv.mkDerivation rec {
>        src = ./fix-paths.patch;
>        inherit asciidoc;
>      })
> +    ./test.patch # Upstream: https://gitlab.gnome.org/GNOME/tracker/-/issues/332

@davidak mentions rebuilding their system, which likely includes steam and steam uses `pkgsi686Linux` internally even on `x86_64`.
