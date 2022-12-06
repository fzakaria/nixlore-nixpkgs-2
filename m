From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Tue, 06 Dec 2022 07:30:44 +0000
Message-ID: <117126.rc1040593697@nixpkgs.nixlore.dev>
In-Reply-To: <117126.rc1040118280@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.rc1040118280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1040593697
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -37,6 +38,7 @@ let
>  
>      TRUSTED_PROXY_IP = cfg.trustedProxy;
>    }
> +  // (if (cfg.database.host != "/run/postgresql" && cfg.database.port != null) then { DB_PORT = toString cfg.database.port; } else {})
>    // (if cfg.smtp.authenticate then { SMTP_LOGIN  = cfg.smtp.user; } else {})

Thanks, fixed.
