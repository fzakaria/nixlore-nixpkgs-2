From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Wed, 15 Jul 2020 12:18:32 +0000
Message-ID: <91121.rc455007348@nixpkgs.nixlore.dev>
In-Reply-To: <91121.rc454906426@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.rc454906426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r455007348
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -1,11 +1,296 @@
> [...]
> +    # We don't want this to run every time a renewal happens
> +    serviceConfig.RemainAfterExit = true;
> +  };
> +
> +  certToConfig = cert: data: let
> +    acmeServer = if data.server != null then data.server else cfg.server;
> +    useDns = data.dnsProvider != null;
> +    keyName = builtins.replaceStrings ["*"] ["_"] data.domain;

Thanks for the explanation! Please add a amsll comment to it next to `keyName`, so this is understandable.
