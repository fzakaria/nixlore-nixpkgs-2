From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Thu, 08 Apr 2021 20:04:24 +0000
Message-ID: <116578.rc610058208@nixpkgs.nixlore.dev>
In-Reply-To: <116578.rc610020826@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.rc610020826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r610058208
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

Some module authors choose the include both a declarative method (`settings`), as well as an override (`configFile`). If that's something you're interested in then my comment can be interpreted as renaming the `define` option to `settings`.

Be aware that the downside of doing this is that many options stop having meaning and it can cause a confusing user experience which almost certainly requires a sysadmin to read the module source code to understand certain implications.

I think in this case `settings` might be sufficient because it maps easily to a nix attribute set. Very easy to convert config.
