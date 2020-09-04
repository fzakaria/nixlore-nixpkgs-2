From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Fri, 04 Sep 2020 23:10:18 +0000
Message-ID: <91121.rc483876520@nixpkgs.nixlore.dev>
In-Reply-To: <91121.rc483823719@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.rc483823719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r483876520
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -1,11 +1,304 @@
> [...]
> +      (builtins.attrNames data.extraDomains)
> +    );
> +
> +    # Create hashes for cert data directories based on configuration
> +    hashData = with builtins; ''
> +      ${data.domain} ${data.keyType}
> +      ${concatStringsSep " " (
> +        extraDomains

After some testing, I found that using `lego run` when domains are appended to an existing cert is not a valid option since it will indeed **always** generate a new key. I needed to work out a way to use `lego renew` for this, which I have done.

What it does is generate a hash specifically for the domains. This is then compared in the bash script to the last run, and depending on whether it has changed it will set the min days to renewal to a very high number to force an immediate renewal. This is a bit of a hack, but there's no other way to do it with lego, and honestly it's not hacky other than this flag.
