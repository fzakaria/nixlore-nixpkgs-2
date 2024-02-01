From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Thu, 01 Feb 2024 14:54:36 +0000
Message-ID: <247118.rc1474612342@nixpkgs.nixlore.dev>
In-Reply-To: <247118@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1474612342
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird-server.nix b/nixos/modules/services/networking/netbird-server.nix
> @@ -0,0 +1,529 @@
> [...]
> +        realm = settings.NETBIRD_DOMAIN;
> +        lt-cred-mech = true;
> +        no-cli = true;
> +
> +        extraConfig = ''
> +          fingerprint
> +
> +          user=${settings.TURN_USER}:${builtins.toString settings.TURN_PASSWORD}

As I said earlier, it is possible to pass this via the command like. Also the config should probably set `external-ip` to `NETBIRD_DOMAIN`
