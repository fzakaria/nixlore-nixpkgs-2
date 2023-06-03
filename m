From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sat, 03 Jun 2023 00:50:56 +0000
Message-ID: <234651.rc1215049073@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1209398528@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1209398528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1215049073
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -247,12 +262,7 @@ let
> [...]
> -    in attrs.passthru.updateScript or [ update-python-libraries filename ];
> -in lib.extendDerivation
> -  (disabled -> throw "${name} not supported for interpreter ${python.executable}")
> -  passthru
> -  self
> +  };
> +in
> +assert (disabled -> throw "${name} not supported for interpreter ${python.executable}");

It turns out that I forgot to consider the `modifier` after `overrideAttrs`. Maybe it was the cause for the original method not to work.

Just corrected it and applied the original disabling approach.
