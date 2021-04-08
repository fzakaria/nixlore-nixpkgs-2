From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Thu, 08 Apr 2021 19:39:13 +0000
Message-ID: <116578.rc610039843@nixpkgs.nixlore.dev>
In-Reply-To: <116578.rc610020826@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.rc610020826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r610039843
X-GitHub-Login: MatthewCroughan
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

Maybe both? I am copying most of the layout of this module from the Cryptpad module, which itself copies from a lot of other Node services. 

Some people prefer to write their config files and specify a path to a config written in the DSL for their app, rather than writing their config entirely in Nix. What you are proposing with `settings` would make it so that it was only possible to configure the app via Nix, the config file could no longer be passed, correct?
