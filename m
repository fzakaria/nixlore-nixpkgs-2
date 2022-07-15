From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.hypothesis: run tests
Date: Fri, 15 Jul 2022 09:19:50 +0000
Message-ID: <181518.rc921981541@nixpkgs.nixlore.dev>
In-Reply-To: <181518.patch.fd05c6b7b406@nixpkgs.nixlore.dev>
References: <181518@nixpkgs.nixlore.dev> <181518.patch.fd05c6b7b406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181518#discussion_r921981541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
> @@ -4,59 +4,66 @@
> [...]
> -  ];
> +    inherit doCheck;
>  
> -  inherit doCheck;
> +    # This file changes how pytest runs and breaks it
> +    preCheck = ''
> +      rm tox.ini
> +    '';

Normally we only remove the problematic arguments because sometimes some of them are actually required
