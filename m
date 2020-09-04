From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Fri, 04 Sep 2020 23:14:36 +0000
Message-ID: <91121.rc483877200@nixpkgs.nixlore.dev>
In-Reply-To: <91121.rc483821178@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.rc483821178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r483877200
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -1,11 +1,304 @@
> [...]
> +    # Create hashes for cert data directories based on configuration
> +    hashData = with builtins; ''
> +      ${data.domain} ${data.keyType}
> +      ${concatStringsSep " " (
> +        extraDomains
> +        ++ data.extraLegoFlags
> +        ++ data.extraLegoRunFlags
> +        ++ data.extraLegoRenewFlags

Added a separator :)
