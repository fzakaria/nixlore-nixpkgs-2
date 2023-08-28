From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/honk: init
Date: Mon, 28 Aug 2023 07:57:16 +0000
Message-ID: <249765.rc1307072264@nixpkgs.nixlore.dev>
In-Reply-To: <249765.rc1307025794@nixpkgs.nixlore.dev>
References: <249765@nixpkgs.nixlore.dev> <249765.rc1307025794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249765#discussion_r1307072264
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/honk.nix b/nixos/modules/services/web-apps/honk.nix
> @@ -0,0 +1,153 @@
> [...]
> +, lib
> +, pkgs
> +, ...
> +}:
> +let
> +  cfg = config.services.honk;
> +
> +  honk-initdb-script = cfg: pkgs.writeShellApplication {

Because I prefer to avoid function to read parameters outside their scope. For sure, it could be done differently, but I believe that specifying each parameter that the function needs to work properly is a better pattern than expecting the function to have access to variables outside its scope.
