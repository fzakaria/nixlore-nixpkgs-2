From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Thu, 08 Apr 2021 19:15:00 +0000
Message-ID: <116578.rc610020826@nixpkgs.nixlore.dev>
In-Reply-To: <116578.patch.badbbb7e056e@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.patch.badbbb7e056e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r610020826
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
> @@ -0,0 +1,79 @@
> [...]
> +    package = mkOption {
> +      default = pkgs.nodePackages.node-red;
> +      defaultText = "pkgs.nodePackages.node-red";
> +      type = types.package;
> +      description = "Node-RED package to use.";
> +    };
> +
> +    configFile = mkOption {

I'm left wondering if we should rename `configFile` to `settings`, change the `type` to `(pkgs.formats.json {}).type`, and then generate a `settings.js` file based on that :thinking: This would eliminate the need for the extra `define` option and make the module more configurable ... and in a declarative way.
