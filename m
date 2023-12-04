From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midisheetmusic: fix tests, migrate to by-name, remove dependencies on dotnetPackages
Date: Mon, 04 Dec 2023 22:25:30 +0000
Message-ID: <257489.rc1414581428@nixpkgs.nixlore.dev>
In-Reply-To: <257489.patch.a941126bb0b5@nixpkgs.nixlore.dev>
References: <257489@nixpkgs.nixlore.dev> <257489.patch.a941126bb0b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257489#discussion_r1414581428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/midisheetmusic/package.nix b/pkgs/by-name/mi/midisheetmusic/package.nix
> @@ -1,19 +1,36 @@
> [...]
> +        sha256 = "1acwsm7p93b1hzfb83ia33145x0w6fvdsfjm9xflsisljxpdx35y";
> +      })
> +    ];
> +  };
> +  deps-unpacked = runCommand "midisheetmusic-deps-unpacked" {} ''
> +    find ${deps} -name '*.nupkg' \
> +      -exec sh -c 'mkdir -p $out/$(basename "$1") && ${unzip}/bin/unzip -d $out/$(basename "$1") "$1"' sh {} \;
> +  '';

Can't we use the standard dep file generation tooling?
