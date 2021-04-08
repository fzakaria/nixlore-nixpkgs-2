From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Thu, 08 Apr 2021 20:21:07 +0000
Message-ID: <116578.rc610070445@nixpkgs.nixlore.dev>
In-Reply-To: <116578.rc610020826@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.rc610020826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r610070445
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

> Be aware that the downside of doing this is that many options stop having meaning

I've seen people say that too many options are a bad thing, yes. But it is fairly common to see a configFile option in Node modules, and other modules. This is the reason home-manager exists isn't it? This difference in opinion?

I would want both, to accommodate the people who don't want to deal with fully declarative configs and purity just yet. 

> rename configFile to settings, change the type to (pkgs.formats.json {}).type, and then generate a settings.js file based on that

Would I or would I not be able to simply pass a `path/to/config.json` if this were implemented? I want people to be able to just write and manage a config.json in their git repo, without having to interface 100% with Nix.
