From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infra-arcana: init at 21.0.1
Date: Mon, 20 Jun 2022 13:45:38 +0000
Message-ID: <178069.rc901679497@nixpkgs.nixlore.dev>
In-Reply-To: <178069.patch.c6f43663056a@nixpkgs.nixlore.dev>
References: <178069@nixpkgs.nixlore.dev> <178069.patch.c6f43663056a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178069#discussion_r901679497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/infra-arcana/default.nix b/pkgs/games/infra-arcana/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake makeWrapper ];
> +  buildInputs = [ SDL2 SDL2_image SDL2_mixer ];
> +
> +  # Some parts of the game don't currently build without a huge patch
> +  # (glibc 2.34-related), so we have to specific. When those changes
> +  # are upstreamed and a new release has been made then we can move to
> +  # default phases.

```suggestion
  # Some parts of the game don't compile with glibc 2.34.
  # When this is fixed upstream we can switch back to the default build flags.
```
