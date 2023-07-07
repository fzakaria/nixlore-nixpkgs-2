From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 1.4.2 -> 1.5.1
Date: Fri, 07 Jul 2023 14:44:33 +0000
Message-ID: <241458.rc1255937380@nixpkgs.nixlore.dev>
In-Reply-To: <241458.patch.a604feb924a7@nixpkgs.nixlore.dev>
References: <241458@nixpkgs.nixlore.dev> <241458.patch.a604feb924a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241458#discussion_r1255937380
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/default.nix b/pkgs/tools/package-management/poetry/default.nix
> @@ -1,39 +1,74 @@
> [...]
> +          inherit version;
> +          hash = "sha256-j/GaOMECHHQhSO3E+By0PX+MaBbS7eKrcq9bhMdJreE=";
> +        };
> +        nativeCheckInputs = old.nativeCheckInputs ++ [
> +          self.time-machine
> +        ];
> +      });
> +      poetry-plugin-export = super.poetry-plugin-export.overridePythonAttrs(old: {

`poetry-plugin-export` should be removed from `python3Packages`.
