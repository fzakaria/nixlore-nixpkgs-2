From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Mon, 29 May 2023 11:00:44 +0000
Message-ID: <167249.rc1209197544@nixpkgs.nixlore.dev>
In-Reply-To: <167249.patch.6faf0f3b6598@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.patch.6faf0f3b6598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r1209197544
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/whoogle-search.nix b/nixos/modules/services/networking/whoogle-search.nix
> @@ -0,0 +1,102 @@
> [...]
> +      serviceConfig = mkMerge [
> +        {
> +          Type = "simple";
> +          DynamicUser = true;
> +          ExecStart = "${pkgs.whoogle-search}/bin/whoogle-search"
> +            + " --host ${cfg.listenAddress}"
> +            + " --port ${builtins.toString cfg.port}"
> +            + optionalString (cfg.httpsOnly) " --https-only";

Nice formatting!
