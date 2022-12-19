From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Mon, 19 Dec 2022 14:12:26 +0000
Message-ID: <205636.rc1052241737@nixpkgs.nixlore.dev>
In-Reply-To: <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1052241737
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,160 @@
> [...]
> +          SuccessExitStatus = "2 3 4";
> +          RestartForceExitStatus="3 4";
> +          User = cfg.user;
> +          Group = cfg.group;
> +          ExecStart = ''
> +            ${cfg.package}/bin/webhook \
> +              -hooks ${hooksFile} \
> +              ${if cfg.enableTemplate then "-template" else ""} \

```suggestion
              ${optionalString cfg.enableTemplate "-template"} \
```
