From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add opentelemetry packages to python3Packages
Date: Tue, 16 May 2023 12:08:42 +0000
Message-ID: <227333.rc1195065503@nixpkgs.nixlore.dev>
In-Reply-To: <227333.patch.4c5d2152b807@nixpkgs.nixlore.dev>
References: <227333@nixpkgs.nixlore.dev> <227333.patch.4c5d2152b807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227333#discussion_r1195065503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-grpc/default.nix b/pkgs/development/python-modules/pytest-grpc/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-C9JoP/00GZRE1wfAqwGXCyLgr7umyx3bbVeMhev+Cb0=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    grpcio
> +    pytest
> +  ];

```suggestion

  buildInputs = [
    pytest
  ];

  propagatedBuildInputs = [
    grpcio
  ];
```
special handling for pytest plugins otherwise we cannot overwrite the pytest version easily
