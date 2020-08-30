From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Sun, 30 Aug 2020 17:41:09 +0000
Message-ID: <91121.rc479796368@nixpkgs.nixlore.dev>
In-Reply-To: <91121.rc471143534@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.rc471143534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r479796368
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -1,11 +1,309 @@
> [...]
> +      (builtins.attrNames data.extraDomains)
> +    );
> +
> +    # Create hashes for cert data directories based on configuration
> +    hashData = with builtins; ''
> +      ${data.domain} ${data.keyType}
> +      ${concatStringsSep " " extraDomains}
> +      ${toString acmeServer} ${toString data.dnsProvider}

I added ocspMustStaple and all the lego flags arguments to the hash too.
