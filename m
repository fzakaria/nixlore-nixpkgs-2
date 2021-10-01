From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_40_=E2=86=92_41?=
Date: Fri, 01 Oct 2021 11:21:11 +0000
Message-ID: <139144.rc720163784@nixpkgs.nixlore.dev>
In-Reply-To: <139144.rc717375952@nixpkgs.nixlore.dev>
References: <139144@nixpkgs.nixlore.dev> <139144.rc717375952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139144#discussion_r720163784
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
> @@ -86,27 +83,25 @@ stdenv.mkDerivation rec {
>      python3
>      sassc
>      gi-docgen
> +    libxml2 # for xmllint

Unfortunately, that currently is not really possible to do conveniently – build systems generally support only single `bindir` per project. (Eventually, I want to have Debian-level granularity packages but that would require massive redesign of Meson and porting the affected projects to Meson.) Though, I wonder if we should explicitly list the outputs used (e.g. `libxml2.bin` here) – it used to be that way in the past.
