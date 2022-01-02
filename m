From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: Refactor eclipse plugin support to leverage p2
Date: Sun, 02 Jan 2022 17:18:52 +0000
Message-ID: <148006.rc777234787@nixpkgs.nixlore.dev>
In-Reply-To: <148006.rc759190278@nixpkgs.nixlore.dev>
References: <148006@nixpkgs.nixlore.dev> <148006.rc759190278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148006#discussion_r777234787
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
> @@ -29,6 +29,18 @@ in rec {
> [...]
> +    description = "Eclipse Platform ${year}-${month}";
> +    src =
> +      fetchurl {
> +        url = "https://www.eclipse.org/downloads/download.php?r=1&nf=1&file=/eclipse/downloads/drops${platform_major}/R-${platform_major}.${platform_minor}-${timestamp}/eclipse-platform-${platform_major}.${platform_minor}-linux-gtk-x86_64.tar.gz";
> +        sha512 = "29hab3ha3spk0048k3mf2x5m80hlh1l6nazsykx0xxrqy9vdkdibv6mq74dzf1n93h1bd5qh9axicnhs465kp7r1irdl04761c1wibi";
> +      };
> +  };
> +

Note that this introduces a (trivial) conflict with https://github.com/NixOS/nixpkgs/pull/150757; you just need the new hash in this new location.
