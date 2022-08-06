From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msmtp: resholve queue scripts
Date: Sat, 06 Aug 2022 14:15:03 +0000
Message-ID: <185343.rc939533423@nixpkgs.nixlore.dev>
In-Reply-To: <185343.patch.f8e3437ef225@nixpkgs.nixlore.dev>
References: <185343@nixpkgs.nixlore.dev> <185343.patch.f8e3437ef225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185343#discussion_r939533423
X-GitHub-Login: Jayman2000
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

Personally, I would prefer it if we stuck to using the tarballs. I haven’t checked, but I would guess that downloading the tarball is going to use less bandwidth than even a shallow clone. More importantly, it would be more decentralized which I think is important. That being said, GitHub is probably more reliable, so this isn’t that big of a deal.
