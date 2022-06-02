From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 19:14:19 +0000
Message-ID: <173937.rc888300587@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc888272076@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc888272076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888300587
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openvpn3/default.nix b/pkgs/tools/networking/openvpn3/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "OpenVPN";
> +    repo = "openvpn3-linux";
> +    rev = "079e9da7f66f5cca59cf80ba8c548f0dedd433db";
> +    sha256 = "sha256-ITSnC105YNYFW1M2bOASFemPZAh+HETIzX2ofABWTho=";
> +  };
> +  patches = [ ./dont-hardcode-gio.patch ]; # remove when v18_beta hits

Think we can't. `fetchpatch` expects a patch file, according to the Nixpkgs manual. But in this case, we just have a regular commit applied on top of what we already have. Correct me if I'm wrong.
