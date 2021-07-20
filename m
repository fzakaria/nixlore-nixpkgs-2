From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etesync-web: init at 0.6.1, nixos/etesync-web: init module and test
Date: Tue, 20 Jul 2021 08:20:59 +0000
Message-ID: <130680.rc672911166@nixpkgs.nixlore.dev>
In-Reply-To: <130680.rc672848543@nixpkgs.nixlore.dev>
References: <130680@nixpkgs.nixlore.dev> <130680.rc672848543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130680#discussion_r672911166
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/etesync-web.nix b/nixos/modules/services/web-apps/etesync-web.nix
> @@ -0,0 +1,50 @@
> [...]
> +        type = types.str;
> +        description = ''
> +          The hostName to serve etesync-web from
> +        '';
> +      };
> +      defaultServer = mkOption {
> +        type = with types; nullOr str;
> +        default = if etebaseHost != "0.0.0.0" then etebaseHost else null;

I'll clarify with a comment. But the idea is that etebase-server's default allowed_host1 is 0.0.0.0, so I'm only setting the etebase host if its not the default.
