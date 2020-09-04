From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Fri, 04 Sep 2020 20:16:45 +0000
Message-ID: <91121.rc483827417@nixpkgs.nixlore.dev>
In-Reply-To: <91121.rc483823719@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.rc483823719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r483827417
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

We won't be creating a new account at least as per the "othersHash" a few lines down. Infact that "othersHash" allows accounts to be shared across certs which is quite useful for avoiding rate limits.

As for the private key, this is really going to depend on functionality in Lego to notice when new domains are added/removed. I'm about to test it, but depending on the outcome we might have no option wrt reusing the cert and key if a full "lego run" is required. As I discovered in last night's commit, lego run won't reuse an existing key it'll create a new one and overwrite. Give me a few minutes to run this test.
