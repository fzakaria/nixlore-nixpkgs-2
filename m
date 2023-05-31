From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volta: init at 1.1.1
Date: Wed, 31 May 2023 20:03:14 +0000
Message-ID: <217233.rc1212251784@nixpkgs.nixlore.dev>
In-Reply-To: <217233.patch.7921cbe15b49@nixpkgs.nixlore.dev>
References: <217233@nixpkgs.nixlore.dev> <217233.patch.7921cbe15b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217233#discussion_r1212251784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/volta/default.nix b/pkgs/development/tools/volta/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-+j3WRpunV+3YfZnyuKA/CsiKr+gOaP2NbmnyoGMN+Mg=";
> +  };
> +
> +  cargoHash = "sha256-g6Ai0QN9cDiNX/YHdMM7/llJ/pCWZtv66wTaKvuN+bE=";
> +
> +  buildInputs = [installShellFiles]
> +  ++ lib.optionals stdenv.isDarwin [darwin.apple_sdk.frameworks.Security libiconv];

```suggestion
  buildInputs = [ installShellFiles ]
    ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security libiconv ];
```
