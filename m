From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eww: 0.2.0 -> 0.3.0
Date: Wed, 08 Jun 2022 20:08:17 +0000
Message-ID: <176776.rc892815377@nixpkgs.nixlore.dev>
In-Reply-To: <176776.rc891754919@nixpkgs.nixlore.dev>
References: <176776@nixpkgs.nixlore.dev> <176776.rc891754919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176776#discussion_r892815377
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/eww/default.nix b/pkgs/applications/window-managers/eww/default.nix
> @@ -10,16 +10,18 @@
> [...]
> -    sha256 = "050zc3w1z9f2vg6sz86mdxf345gd3s3jf09gf4y8y1mqkzs86b8x";
> +    sha256 = "055il2b3k8x6mrrjin6vkajpksc40phcp4j1iq0pi8v3j7zsfk1a";
>    };
>  
> -  cargoSha256 = "sha256-LejnTVv9rhL9CVW1fgj2gFv4amHQeziu5uaH2ae8AAw=";
> +  cargoSha256 = "sha256-3hGA730g8E4rwQ9V0wSLUcAEmockXi+spwp50cgf0Mw=";
> +
> +  cargoPatches = [ ./Cargo.lock.patch ];

Usually when you'd patch a lockfile it's because the dependencies haven't been updated or the file doesn't exist at all.

For replacing one version string substituteInPlace will do fine.
