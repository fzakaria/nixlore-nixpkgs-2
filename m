From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Thu, 08 Jun 2023 01:06:37 +0000
Message-ID: <236295.rc1222335968@nixpkgs.nixlore.dev>
In-Reply-To: <236295.rc1220735094@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev> <236295.rc1220735094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#discussion_r1222335968
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -16,6 +16,20 @@ in
> [...]
> +    packages.lemmy-server = mkOption {
> +      type = types.package;
> +      description = lib.mdDoc "lemmy-server package to use.";
> +      default = pkgs.lemmy-server;
> +      defaultText = literalExpression "pkgs.lemmy-server";
> +    };
> +
> +    packages.lemmy-ui = mkOption {

There is already a ui section in the config, how aboit we put the package option for the UI there. Then mosr likely we should make a server config as well and put the server package option there ?
I dont feel too strong about those, just brainstorming here.
