From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dask-yarn: init at 0.9
Date: Tue, 29 Mar 2022 09:34:03 +0000
Message-ID: <165226.rc837265396@nixpkgs.nixlore.dev>
In-Reply-To: <165226.rc835773809@nixpkgs.nixlore.dev>
References: <165226@nixpkgs.nixlore.dev> <165226.rc835773809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165226#discussion_r837265396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skein/default.nix b/pkgs/development/python-modules/skein/default.nix
> @@ -2,39 +2,51 @@
> [...]
> +  jarHash = "sha256-UGiEoTZ17IhLG72FZ18Zb+Ej4T8z9rMIMDUxzSZGZyY=";
> +  skeinJar = callPackage ./skeinjar.nix { inherit pname version jarHash; };
> +
>    disabled = isPy27;
>  
> -  propagatedBuildInputs = with pythonPackages; [ cryptography grpcio grpcio-tools jupyter pytest pyyaml requests jre ];
> +  propagatedBuildInputs = [ cryptography grpcio pyyaml ];
> +  buildInputs = [ pytest jupyter grpcio-tools ];

Can you provide the full log? I am not sure how this is loaded in the build step. Is it already doing tests there?
