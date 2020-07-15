From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Wed, 15 Jul 2020 09:09:08 +0000
Message-ID: <91121.rc454906426@nixpkgs.nixlore.dev>
In-Reply-To: <91121.patch.34b5c5c1a408@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.patch.34b5c5c1a408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r454906426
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

Why do we slugify this only here, and not for `cert`?

Is this there to make bash happy? Or is this some standard used by other clients as well? If it's only the former, I'd rather see our shell script being able to handle * (as we put it in double quotes).
