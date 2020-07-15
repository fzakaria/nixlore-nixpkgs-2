From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Wed, 15 Jul 2020 11:50:17 +0000
Message-ID: <91121.rc454992496@nixpkgs.nixlore.dev>
In-Reply-To: <91121.rc454906426@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.rc454906426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r454992496
X-GitHub-Login: m1cr0man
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

An end user will never see this either, we rename all the certs in /var/lib/acme/<cert> to something more easily referenced. I might add a test which covers having a star in the `cert` variable to ensure that the scripts always work in that scenario.
