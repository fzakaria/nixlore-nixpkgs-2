From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Mon, 19 Dec 2022 14:20:40 +0000
Message-ID: <205636.rc1052252114@nixpkgs.nixlore.dev>
In-Reply-To: <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1052252114
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,160 @@
> [...]
> +      webhook = {
> +        description = "Webhook service";
> +        after = [ "network.target" ];
> +        environment = {
> +          STNORESTART = "yes";
> +          STNOUPGRADE = "yes";
> +          inherit (cfg);
> +        } // config.networking.proxy.envVars;

This looks like it was cargo-culted from the Syncthing service.

```suggestion
        environment = config.networking.proxy.envVars;
```
