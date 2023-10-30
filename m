From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/microsoft-edge: Reuse chromium tests to add tests for microsoft-edge
Date: Mon, 30 Oct 2023 16:04:19 +0000
Message-ID: <257165.rc1376466220@nixpkgs.nixlore.dev>
In-Reply-To: <257165.patch.0e9c366147ce@nixpkgs.nixlore.dev>
References: <257165@nixpkgs.nixlore.dev> <257165.patch.0e9c366147ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257165#discussion_r1376466220
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/microsoft-edge.nix b/nixos/tests/microsoft-edge.nix
> @@ -0,0 +1,41 @@
> [...]
> +, channelMap ? { # Maps "channels" to packages
> +    stable        = pkgs.microsoft-edge;
> +    beta          = pkgs.microsoft-edge-beta;
> +    dev           = pkgs.microsoft-edge-dev;
> +  }
> +}:
> +with import ../lib/testing-python.nix { inherit system pkgs; };
> +with pkgs.lib;

I'd try to avoid to bring too many attributes into the full scope (see https://nix.dev/recipes/best-practices#with-scopes) and instead either use full references or explicitly inherit the ones you need into the scope.
