From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: init
Date: Mon, 27 Dec 2021 13:25:50 +0000
Message-ID: <152333.rc775498419@nixpkgs.nixlore.dev>
In-Reply-To: <152333.patch.37e759d9c861@nixpkgs.nixlore.dev>
References: <152333@nixpkgs.nixlore.dev> <152333.patch.37e759d9c861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152333#discussion_r775498419
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/webhook.nix b/nixos/modules/services/web-servers/webhook.nix
> @@ -0,0 +1,80 @@
> [...]
> +    systemd.services.webhook = {
> +      description = "Webhook service";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      path = cfg.path;
> +      serviceConfig = {
> +        Type = "simple";
> +        User = user;

shoud also set `Group`: https://github.com/NixOS/nixpkgs/issues/148555
