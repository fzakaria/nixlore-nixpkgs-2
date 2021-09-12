From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sun, 12 Sep 2021 10:58:18 +0000
Message-ID: <119719.rc706818917@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc619719617@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc619719617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r706818917
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,276 @@
> [...]
> +    };
> +  };
> +
> +  ###### Implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.etc."seafile/ccnet.conf".source = ccnetConf;

@greizgh I'd like to hear whether you intend to change this within this PR.
When introducing MySQL/MariaDB support, I need to adopt a solution that allows substituting secrets without storing them world-readable in nix store, and this is the approach I'd take anyways.

You can of course prefer to leave it as it is know and let me change the config location approach, or we can already do the correct thing from the start.

This is my last nit-pick before approving this PR-
