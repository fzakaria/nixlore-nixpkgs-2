From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 29 May 2023 15:12:15 +0000
Message-ID: <234651.rc1209398528@nixpkgs.nixlore.dev>
In-Reply-To: <234651.r1449421826@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.r1449421826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1209398528
X-GitHub-Login: roberth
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

This evaluates the check more eagerly than it used to. `extendDerivation` only added it to the outputs and `drvPath`.
This will run the checks before returning the result, which makes the check less lazy, which could result in performance loss and more infinite recursions.
