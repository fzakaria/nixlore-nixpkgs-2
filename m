From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.soco: 0.21.2 -> 0.21.2
Date: Mon, 01 Mar 2021 09:49:25 +0000
Message-ID: <114723.rc584573384@nixpkgs.nixlore.dev>
In-Reply-To: <114723.patch.ee06463b2a4e@nixpkgs.nixlore.dev>
References: <114723@nixpkgs.nixlore.dev> <114723.patch.ee06463b2a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114723#discussion_r584573384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soco/default.nix b/pkgs/development/python-modules/soco/default.nix
> @@ -15,42 +18,55 @@
> [...]
> +    requests-mock
>      sphinx
>      sphinx_rtd_theme
>    ];
>  
> +  passthru.updateScript = nix-update-script {
> +    attrPath = "python3Packages.${pname}";
> +  };

I would prefer if people would just use ``nix-update python3Packages.soco`` instead of adding those 3 lines to everything.
