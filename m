From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: open binary directly
Date: Thu, 02 Jun 2022 14:02:14 +0000
Message-ID: <173613.rc887989100@nixpkgs.nixlore.dev>
In-Reply-To: <173613.rc887895761@nixpkgs.nixlore.dev>
References: <173613@nixpkgs.nixlore.dev> <173613.rc887895761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173613#discussion_r887989100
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

You don't "build from source" an Electron app, what the Itch developers do to create the "binary package" (in quotes because it's not binary) are things like converting TypeScript to JavaScript, there is no point doing this sort of stuff in Nixpkgs.
Every Electron package on Nixpkgs (and I suppose the AUR too) fetches the "binary" directly.
