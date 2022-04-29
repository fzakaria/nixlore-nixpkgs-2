From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailman: refactor package structure
Date: Fri, 29 Apr 2022 06:43:27 +0000
Message-ID: <170797.rc861496431@nixpkgs.nixlore.dev>
In-Reply-To: <170797.patch.72a14ea563a3@nixpkgs.nixlore.dev>
References: <170797@nixpkgs.nixlore.dev> <170797.patch.72a14ea563a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170797#discussion_r861496431
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6548,7 +6540,11 @@ in {
> [...]
>    poster3 = callPackage ../development/python-modules/poster3 { };
>  
> -  postorius = callPackage ../servers/mail/mailman/postorius.nix { };
> +  postorius = throw "Please use pkgs.mailmanPackages.postorius";
> +  hyperkitty = throw "Please use pkgs.mailmanPackages.hyperkitty";
> +  mailman = throw "Please use pkgs.mailman";
> +  mailman-hyperkitty = throw "Please use pkgs.mailmanPackages.mailman-hyperkitty";
> +  mailman-web = throw "Please use pkgs.mailman-web";

These should go in `python-aliases.nix`.
