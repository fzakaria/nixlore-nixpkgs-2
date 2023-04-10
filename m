From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc2538-bsl: init at unstable-2022-08-03
Date: Mon, 10 Apr 2023 19:47:01 +0000
Message-ID: <221394.rc1162029849@nixpkgs.nixlore.dev>
In-Reply-To: <221394.patch.7d93691caeeb@nixpkgs.nixlore.dev>
References: <221394@nixpkgs.nixlore.dev> <221394.patch.7d93691caeeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221394#discussion_r1162029849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cc2538-bsl/default.nix b/pkgs/tools/misc/cc2538-bsl/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    intelhex
> +    pyserial
> +    python-magic
> +  ];
> +
> +  preBuild = ''
> +    export SETUPTOOLS_SCM_PRETEND_VERSION="${setuptoolsVersion}"
> +  '';

```suggestion
  env.SETUPTOOLS_SCM_PRETEND_VERSION = "0.1.dev0+g${lib.substring 0 7 src.rev}";
```
