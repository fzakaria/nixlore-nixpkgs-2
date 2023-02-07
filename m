From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin: pin flask-babel to fix build failure
Date: Tue, 07 Feb 2023 06:32:33 +0000
Message-ID: <214311.rc1098227698@nixpkgs.nixlore.dev>
In-Reply-To: <214311.rc1097938968@nixpkgs.nixlore.dev>
References: <214311@nixpkgs.nixlore.dev> <214311.rc1097938968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214311#discussion_r1098227698
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -74,6 +75,17 @@ let
> [...]
> +      version = "2.0.0";
> +      src = fetchPypi {
> +        inherit pname version;
> +        sha256 = "f9faf45cdb2e1a32ea2ec14403587d4295108f35017a7821a2b1acb8cfd9257d";
> +      };
> +      nativeBuildInputs = [ ];
> +      format = "setuptools";
> +      outputs = [ "out" ];

Well, due to the update of `flask-babel` there is now:
```
outputs = [
    "out"
    "doc"
  ];
```
and the override does not prove `doc`.
The error message is:
`error: builder for '/nix/store/pz3rhdsvc0m0s8in3pqafvbifblbimq4-python3.10-flask-babel-2.0.0.drv' failed to produce output path for output 'doc' at '/nix/store/pz3rhdsvc0m0s8in3pqafvbifblbimq4-python3.10-flask-babel-2.0.0.drv'`
