From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msmtp: resholve queue scripts
Date: Sun, 07 Aug 2022 00:43:43 +0000
Message-ID: <185343.rc939590352@nixpkgs.nixlore.dev>
In-Reply-To: <185343.rc939533423@nixpkgs.nixlore.dev>
References: <185343@nixpkgs.nixlore.dev> <185343.rc939533423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185343#discussion_r939590352
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/msmtp/default.nix b/pkgs/applications/networking/msmtp/default.nix
> @@ -1,59 +1,131 @@
> [...]
> -  src = fetchurl {
> -    url = "https://marlam.de/${pname}/releases/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-2TriqvwPSK99ydCzlN8buABYi4tOjQltizzyJTROsRE=";
> +  src = fetchFromGitHub {
> +    owner = "marlam";
> +    repo = "msmtp-mirror";
> +    rev = "msmtp-${version}";
> +    hash = "sha256-RcQZ7Vm8UjJJoogkmUmZ+/2fz7C4AcVYY/kTOlfz7+I=";

`fetchFromGitHub` and friends are pretty efficient as they do fetch tarballs (or zips - don't recall) *and* with the upcoming changes to nix itself, it will support not having to actually unpack the archive but instead continue to work directly from the downloaded archive.

GH is less likely to be unavailable compared to $SOME_RANDOM_GUYS_OWN_SITE - that's really all.
