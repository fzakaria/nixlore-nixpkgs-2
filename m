From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: Refactor eclipse plugin support to leverage p2
Date: Tue, 30 Nov 2021 11:33:52 +0000
Message-ID: <148006.rc759190278@nixpkgs.nixlore.dev>
In-Reply-To: <148006.patch.c086874451e9@nixpkgs.nixlore.dev>
References: <148006@nixpkgs.nixlore.dev> <148006.patch.c086874451e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148006#discussion_r759190278
X-GitHub-Login: eliasvasylenko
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

On reflection this move was unnecessary, but it's benign. The motivation I suppose is that this is the "most minimal" eclipse, so it goes first! It may also be possible to refactor the others to build on top of this one using the same mechanisms that are used to install plugins, which would simply things a bit ... but this is probably an "if it ain't broke don't fix it" situation.
