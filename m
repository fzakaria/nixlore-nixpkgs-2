From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: init
Date: Tue, 28 Dec 2021 14:21:14 +0000
Message-ID: <152333.rc775930402@nixpkgs.nixlore.dev>
In-Reply-To: <152333.rc775925318@nixpkgs.nixlore.dev>
References: <152333@nixpkgs.nixlore.dev> <152333.rc775925318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152333#discussion_r775930402
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/webhook.nix b/nixos/modules/services/web-servers/webhook.nix
> @@ -0,0 +1,91 @@
> [...]
> +        '';
> +      };
> +    };
> +
> +    users = {
> +      users = mkIf (cfg.user == null) {
> +        webhook.isSystemUser = true;
> +        inherit group;

Is there a reason to not follow the standard convention of providing a default value of "webhook" and provisioning the user based on that? Almost every other module does this.
