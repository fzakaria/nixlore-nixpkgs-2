From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trust-dns: init
Date: Thu, 13 Jul 2023 11:02:12 +0000
Message-ID: <243244.rc1262397047@nixpkgs.nixlore.dev>
In-Reply-To: <243244.patch.64645a696a48@nixpkgs.nixlore.dev>
References: <243244@nixpkgs.nixlore.dev> <243244.patch.64645a696a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243244#discussion_r1262397047
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/trust-dns.nix b/nixos/modules/services/networking/trust-dns.nix
> @@ -0,0 +1,175 @@
> [...]
> +          ${cfg.package}/bin/named --config ${configFile} ${flagsStr}
> +        '';
> +        Type = "simple";
> +        Restart = "on-failure";
> +        RestartSec = "10s";
> +
> +        User = "trust-dns";
> +        Group = "trust-dns";

why not remove the Group and the User completely ?
