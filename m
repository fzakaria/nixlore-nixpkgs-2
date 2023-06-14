From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiltfive: init at 1.3.2
Date: Wed, 14 Jun 2023 13:12:49 +0000
Message-ID: <236695.rc1229599764@nixpkgs.nixlore.dev>
In-Reply-To: <236695.rc1225992643@nixpkgs.nixlore.dev>
References: <236695@nixpkgs.nixlore.dev> <236695.rc1225992643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236695#discussion_r1229599764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tiltfive/control-panel.nix b/pkgs/games/tiltfive/control-panel.nix
> @@ -0,0 +1,63 @@
> [...]
> +, fetchurl
> +, nixosTests
> +
> +, gtk3
> +, glfw
> +}:
> +
> +let srcs = import ./srcs.nix { inherit fetchurl; }; in

We can re-use the src and version attr of one package in another without this extra trick. We just need to find one main package and then we could do ``inherit (tiltfive-control-panel) version src;``
