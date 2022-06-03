From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: open binary directly
Date: Fri, 03 Jun 2022 12:43:53 +0000
Message-ID: <173613.rc888908305@nixpkgs.nixlore.dev>
In-Reply-To: <173613.rc887895761@nixpkgs.nixlore.dev>
References: <173613@nixpkgs.nixlore.dev> <173613.rc887895761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173613#discussion_r888908305
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/itch/default.nix b/pkgs/games/itch/default.nix
> @@ -1,30 +1,53 @@
> [...]
> +  };
> +  patches = [ ./itch.patch ];
> +  butler = fetchzip {
> +    stripRoot = false;
> +    url = "https://broth.itch.ovh/butler/linux-amd64/15.21.0/butler.zip";
> +    sha256 = "sha256-jHni/5qf7xST6RRonP2EW8fJ6647jobzrnHe8VMx4IA=";
> +  };
> +  itch-setup = fetchzip {

I added the source provenance, though searching which packages define it yields no result.
I didn't know it existed...
