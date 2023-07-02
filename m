From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbt-core: init at 1.4.4
Date: Sun, 02 Jul 2023 04:56:36 +0000
Message-ID: <220305.rc1249215604@nixpkgs.nixlore.dev>
In-Reply-To: <220305.patch.75d6051294ec@nixpkgs.nixlore.dev>
References: <220305@nixpkgs.nixlore.dev> <220305.patch.75d6051294ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220305#discussion_r1249215604
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dbt/default.nix b/pkgs/development/tools/dbt/default.nix
> @@ -0,0 +1,178 @@
> [...]
> +    ];
> +
> +    pythonImportsCheck = [ "mashumaro" ];
> +  };
> +
> +  logbook = python3Packages.buildPythonPackage rec {
> +    pname = "Logbook";
> +    version = "1.5.3";

The current version of `logbook` in python-modules is now 1.5.3 so it can be used directly. I think in most cases we can simply relax the dependency constraints by using `pythonRelaxDepsHook`. It seems like dbt-core has a lot of aggressive caps but often I see dependency constraints being updated without code changes.
