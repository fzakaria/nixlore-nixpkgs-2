From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Mon, 19 Dec 2022 14:48:24 +0000
Message-ID: <205636.rc1052291504@nixpkgs.nixlore.dev>
In-Reply-To: <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1052291504
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,160 @@
> [...]
> +          ExecStart = ''
> +            ${cfg.package}/bin/webhook \
> +              -hooks ${hooksFile} \
> +              ${if cfg.enableTemplate then "-template" else ""} \
> +              -ip ${cfg.ip} \
> +              -port ${toString cfg.port} \
> +              -urlprefix ${cfg.urlPrefix}
> +          '';

We might want to add an `extraArgs` option for arguments that are not supported by the module.
