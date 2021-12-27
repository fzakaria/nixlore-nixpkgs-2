From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: init
Date: Mon, 27 Dec 2021 13:24:19 +0000
Message-ID: <152333.rc775497836@nixpkgs.nixlore.dev>
In-Reply-To: <152333.patch.37e759d9c861@nixpkgs.nixlore.dev>
References: <152333@nixpkgs.nixlore.dev> <152333.patch.37e759d9c861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152333#discussion_r775497836
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/webhook.nix b/nixos/modules/services/web-servers/webhook.nix
> @@ -0,0 +1,80 @@
> [...]
> +      description = "Group webhook service runs as.";
> +      type = with types; nullOr str;
> +    };
> +
> +    settings = mkOption {
> +      default = null;
> +      description = "Webhook service settings.";
> +      type = with types; listOf attrs;

since this seems to be used only to generate json files, check out `pkgs.formats.json`
