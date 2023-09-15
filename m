From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ywsd: init at 0.13.1
Date: Fri, 15 Sep 2023 00:23:48 +0000
Message-ID: <255142.rc1326646867@nixpkgs.nixlore.dev>
In-Reply-To: <255142.rc1326400411@nixpkgs.nixlore.dev>
References: <255142@nixpkgs.nixlore.dev> <255142.rc1326400411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255142#discussion_r1326646867
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ywsd/default.nix b/pkgs/development/python-modules/ywsd/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +      src = fetchFromGitHub {
> +        owner = "sqlalchemy";
> +        repo = "sqlalchemy";
> +        rev = "refs/tags/rel_${lib.replaceStrings [ "." ] [ "_" ] version}";
> +        hash = "sha256-v7xHfN8we7BZ1eQwrQ/jMnlWgxsmrdYPsHpAFeS9Fhg=";
> +      };
> +      doCheck = false;
> +    }))

We cannot override other packages in python modules. This is because the dependencies become too complex to control.
Is this an application? If so, please move it to pkgs/by-name/... instead of python modules.
You can leave the overrides as they are.
