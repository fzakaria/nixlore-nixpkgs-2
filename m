From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: init module
Date: Tue, 25 Jul 2023 10:13:10 +0000
Message-ID: <245184.rc1273314248@nixpkgs.nixlore.dev>
In-Reply-To: <245184.rc1272526191@nixpkgs.nixlore.dev>
References: <245184@nixpkgs.nixlore.dev> <245184.rc1272526191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245184#discussion_r1273314248
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/audiobookshelf.nix b/nixos/modules/services/web-apps/audiobookshelf.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +    users.users = mkIf (cfg.user == "audiobookshelf") {
> +      audiobookshelf = {
> +        group = cfg.group;
> +        description = "Audiobookshelf Daemon user";
> +        isSystemUser = true;
> +      };
> +    };

Which is why [`StateDirectory` creates it before running the service](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#RuntimeDirectory=).
