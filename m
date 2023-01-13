From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Stash-bin: Init at 0.18.0
Date: Fri, 13 Jan 2023 11:59:08 +0000
Message-ID: <210307.rc1069332798@nixpkgs.nixlore.dev>
In-Reply-To: <210307@nixpkgs.nixlore.dev>
References: <210307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210307#discussion_r1069332798
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/stash/default.nix b/pkgs/servers/stash/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  name = "stash-${version}";
> +
> +  executable = fetchurl {
> +    inherit (plat) sha256;
> +    url = "https://github.com/stashapp/stash/releases/download/v${version}/stash-${plat.name}";
> +    executable = true;
> +  };

this should *really* be built from source. pulling binary releases does not respect the usual nixos conventions and is a really easy way to inject nonreproducibility into a package.
