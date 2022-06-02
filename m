From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 20:26:58 +0000
Message-ID: <173937.rc888385499@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc888274870@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc888274870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888385499
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openvpn3/default.nix b/pkgs/tools/networking/openvpn3/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +    rev = "079e9da7f66f5cca59cf80ba8c548f0dedd433db";
> +    sha256 = "sha256-ITSnC105YNYFW1M2bOASFemPZAh+HETIzX2ofABWTho=";
> +  };
> +  patches = [ ./dont-hardcode-gio.patch ]; # remove when v18_beta hits
> +
> +  postPatch = ''
> +    substituteInPlace ./update-version-m4.sh --replace 'VERSION="$(git describe --always --tags)"' "VERSION=v${version}"
> +    ./update-version-m4.sh

We'd have to run `autoreconf` manually, then, because `autoreconfPhase` runs before `preConfigure`. `autoreconfPhase` depends on `version.m4` being there, but that means we'd have to run `./update-version-m4.sh` first. I've done some research on running `autoreconf` manually, but no luck so far.
