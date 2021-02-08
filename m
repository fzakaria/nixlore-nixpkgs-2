From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Backport account rate limit fixes and tmpfile removal
Date: Mon, 08 Feb 2021 15:18:33 +0000
Message-ID: <112145.rc572128907@nixpkgs.nixlore.dev>
In-Reply-To: <112145.patch.1f054921b5cd@nixpkgs.nixlore.dev>
References: <112145@nixpkgs.nixlore.dev> <112145.patch.1f054921b5cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112145#discussion_r572128907
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -7,6 +7,11 @@ let
>    numCerts = length (builtins.attrNames cfg.certs);
>    _24hSecs = 60 * 60 * 24;
>  
> +  # Used to make unique paths for each cert/account config set
> +  mkHash = with builtins; val: substring 0 20 (hashString "sha256" val);

@m1cr0man What happens if the first 20 characters of the hash are not unique?
