From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etesync-web: init at 0.6.1, nixos/etesync-web: init module and test
Date: Tue, 20 Jul 2021 10:05:44 +0000
Message-ID: <130680.rc672987028@nixpkgs.nixlore.dev>
In-Reply-To: <130680.rc672848543@nixpkgs.nixlore.dev>
References: <130680@nixpkgs.nixlore.dev> <130680.rc672848543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130680#discussion_r672987028
X-GitHub-Login: felschr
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

I think this is actually useful, since it won't cause `etesync-web` to be rebuilt for the default setup.
