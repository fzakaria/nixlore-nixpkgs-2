From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hase: init at unstable-2020-10-06
Date: Sat, 11 Mar 2023 16:14:00 +0000
Message-ID: <220664.rc1133114670@nixpkgs.nixlore.dev>
In-Reply-To: <220664.patch.7c64de6fb827@nixpkgs.nixlore.dev>
References: <220664@nixpkgs.nixlore.dev> <220664.patch.7c64de6fb827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220664#discussion_r1133114670
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sparrow3d/default.nix b/pkgs/development/libraries/sparrow3d/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  postConfigure = ''
> +    # sparrow expects the SDL_* libraries to already be on the ld path
> +    NIX_CFLAGS_COMPILE=$(pkg-config --cflags SDL_image SDL_ttf SDL_mixer SDL_net)
> +  '';
> +
> +  buildPhase = ''
> +    make dynamic
> +  '';

```suggestion
  buildFlags = [ "dynamic" ];
```
