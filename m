From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyefergy: init at 0.1.0
Date: Wed, 06 Oct 2021 13:59:39 +0000
Message-ID: <140274.rc723306589@nixpkgs.nixlore.dev>
In-Reply-To: <140274.rc720857066@nixpkgs.nixlore.dev>
References: <140274@nixpkgs.nixlore.dev> <140274.rc720857066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140274#discussion_r723306589
X-GitHub-Login: fabaff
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

Yes, relative path would work.
