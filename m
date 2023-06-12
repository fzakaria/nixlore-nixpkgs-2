From: "q3k" <q3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiltfive: init at 1.3.2
Date: Mon, 12 Jun 2023 09:37:27 +0000
Message-ID: <236695.rc1226375211@nixpkgs.nixlore.dev>
In-Reply-To: <236695.rc1225992643@nixpkgs.nixlore.dev>
References: <236695@nixpkgs.nixlore.dev> <236695.rc1225992643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236695#discussion_r1226375211
X-GitHub-Login: q3k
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

Both `control-panel.nix`/`tiltfive-control-panel` and `driver.nix`/`tiltfive-driver` use the same source (`tiltfive_driver_${version}_amd64.unpacked_debs.tar.xz`). Inlining srcs.nix would mean having the same source (alongside version, hash, etc) declared twice, once in each file for each derivation. Plus the version would also be duplicated across three derivation sources.

For DRY, I would think it's better to keep it as is (or deduplicate it some other way), no?
