From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eww: 0.2.0 -> 0.3.0
Date: Thu, 09 Jun 2022 10:05:56 +0000
Message-ID: <176776.rc893318932@nixpkgs.nixlore.dev>
In-Reply-To: <176776.rc891754919@nixpkgs.nixlore.dev>
References: <176776@nixpkgs.nixlore.dev> <176776.rc891754919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176776#discussion_r893318932
X-GitHub-Login: NobbZ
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

I do not see `substituteInPlace` here, as the match is too complicated. We want to avoid substituting the wrong 0.2.0 in the process!

At the same time, we also want the build to fail in the moment that the patch doesn't apply anymore.

In my opinion it is either a patchfile to be used here, or some mechanism that understands the TOML and can emit an updated TOML, similar to how one would/could use `jq` do patch a JSON file.
