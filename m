From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.doit: 0.35.0 -> 0.36.0
Date: Thu, 28 Jul 2022 22:52:45 +0000
Message-ID: <183087.rc932737646@nixpkgs.nixlore.dev>
In-Reply-To: <183087.patch.12570906b2a3@nixpkgs.nixlore.dev>
References: <183087@nixpkgs.nixlore.dev> <183087.patch.12570906b2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183087#discussion_r932737646
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doit/default.nix b/pkgs/development/python-modules/doit/default.nix
> @@ -3,40 +3,53 @@
> [...]
> -  ];
> +  pythonImportsCheck = [ "doit" ];
> +
> +  # check in passthru.tests.pytest to escape infinite recursion with doit-py
> +  doCheck = false;
> +
> +  passthru.tests = {
> +    pytest = callPackage ./tests.nix { };

Suggest using the self-override pattern discussed for `bsuite` rather than the slightly odd dummy-package approach.
