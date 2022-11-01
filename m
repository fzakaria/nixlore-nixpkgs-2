From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 9.0.0 -> 10.0.1
Date: Tue, 01 Nov 2022 17:02:43 +0000
Message-ID: <198805.rc1010673809@nixpkgs.nixlore.dev>
In-Reply-To: <198805.rc1010664469@nixpkgs.nixlore.dev>
References: <198805@nixpkgs.nixlore.dev> <198805.rc1010664469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198805#discussion_r1010673809
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -63,12 +61,27 @@ buildPythonPackage rec {
> [...]
> +        "ArrowDataset"
> +        "ArrowFlight"
> +        "Parquet"
> +      ];
> +    in
> +    [
> +      "-DCMAKE_INSTALL_RPATH=${ARROW_HOME}/lib"
> +    ] ++ map (c: "-D${c}_DIR=${ARROW_HOME}/lib/cmake/${c}") components;

pyarrow doesn't seem to be able to find arrow-cpp's cmake config files without this. I don't know exactly why this is now a requirement.
