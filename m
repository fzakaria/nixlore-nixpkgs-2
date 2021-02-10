From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Backport account rate limit fixes and tmpfile removal
Date: Wed, 10 Feb 2021 11:02:48 +0000
Message-ID: <112145.rc573636448@nixpkgs.nixlore.dev>
In-Reply-To: <112145.rc572128907@nixpkgs.nixlore.dev>
References: <112145@nixpkgs.nixlore.dev> <112145.rc572128907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112145#discussion_r573636448
X-GitHub-Login: m1cr0man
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

Cert/account folders have the same name for different certs. Lego creates subdirectories that are unique per domain/account. This is a non issue.
