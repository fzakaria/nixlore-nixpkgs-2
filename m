From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: init 0.96.0
Date: Sat, 28 Nov 2020 17:38:14 +0000
Message-ID: <98234.rc532086578@nixpkgs.nixlore.dev>
In-Reply-To: <98234.patch.903b2aa9a628@nixpkgs.nixlore.dev>
References: <98234@nixpkgs.nixlore.dev> <98234.patch.903b2aa9a628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98234#discussion_r532086578
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -0,0 +1,433 @@
> [...]
> +      allowedTCPPorts = [ cfg.config.port ];
> +    };
> +
> +    users.users = mkIf (cfg.user == "n8n") {
> +      n8n = {
> +        group = cfg.group;
> +        home = "/var/lib/${config.systemd.services.n8n.serviceConfig.StateDirectory}";
> +        createHome = true;

You don't want this. You have `StateDirectory`, which achieves this.
