From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyefergy: init at 0.1.0
Date: Sun, 03 Oct 2021 17:02:07 +0000
Message-ID: <140274.rc720857066@nixpkgs.nixlore.dev>
In-Reply-To: <140274.patch.d96e16638f0b@nixpkgs.nixlore.dev>
References: <140274@nixpkgs.nixlore.dev> <140274.patch.d96e16638f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140274#discussion_r720857066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iso4217/default.nix b/pkgs/development/python-modules/iso4217/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  preBuild = ''
> +    # The table is already downloaded
> +    export ISO4217_DOWNLOAD=0
> +    # Copy the table file to satifiy the build process
> +    cp -r ${table} /build/source/$pname/table.xml

Please don't reference /build. Can we use a relative path?
