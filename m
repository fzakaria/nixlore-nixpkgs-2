From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 16:33:24 +0000
Message-ID: <173937.rc888160821@nixpkgs.nixlore.dev>
In-Reply-To: <173937.patch.445f0e645e3d@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.patch.445f0e645e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888160821
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openvpn3/default.nix b/pkgs/tools/networking/openvpn3/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +    repo = "openvpn3-linux";
> +    rev = "079e9da7f66f5cca59cf80ba8c548f0dedd433db";
> +    sha256 = "sha256-ITSnC105YNYFW1M2bOASFemPZAh+HETIzX2ofABWTho=";
> +  };
> +  patches = [ ./dont-hardcode-gio.patch ]; # remove when v18_beta hits
> +
> +  postPatch = ''
> +    substituteInPlace ./update-version-m4.sh --replace 'VERSION="$(git describe --always --tags)"' "VERSION=v${version}"

Please add a `leaveDotGit = true` to `fetchFromGitHub` if you're gonna do this.
