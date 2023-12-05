From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midisheetmusic: fix tests, migrate to by-name, remove dependencies on dotnetPackages
Date: Tue, 05 Dec 2023 08:39:34 +0000
Message-ID: <257489.rc1415142068@nixpkgs.nixlore.dev>
In-Reply-To: <257489.rc1414581428@nixpkgs.nixlore.dev>
References: <257489@nixpkgs.nixlore.dev> <257489.rc1414581428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257489#discussion_r1415142068
X-GitHub-Login: mdarocha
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

Not in this case, since this is a .NET Framework project, and out tooling doesn't support it (and it doesn't have to, since there's only like 1 or 2 packages using .NET Framework in nixpkgs)
