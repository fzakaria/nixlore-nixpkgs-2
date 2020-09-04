From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Fri, 04 Sep 2020 20:06:29 +0000
Message-ID: <91121.rc483823719@nixpkgs.nixlore.dev>
In-Reply-To: <91121.patch.34b5c5c1a408@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.patch.34b5c5c1a408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r483823719
X-GitHub-Login: immae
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

This means that you’ll create a new account *and* a new private key whenever you add or remove a domain from the list. It might seem harmless but it’s not, especially because of the private key problem: if you fix the key in your http header (aka "public key pinning") then the private key will change at any domain list change and it would render the whole pinning useless (in addition to making browser refuse to connect to the website)

A change of domain list should *not* provoke a new account/public key. If it does, it should be clearly mentionned in the documentation I think.
