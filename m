From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtx: init at 1.30.5
Date: Wed, 31 May 2023 19:57:15 +0000
Message-ID: <218450.rc1212245585@nixpkgs.nixlore.dev>
In-Reply-To: <218450.patch.66cbf0144b06@nixpkgs.nixlore.dev>
References: <218450@nixpkgs.nixlore.dev> <218450.patch.66cbf0144b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218450#discussion_r1212245585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rtx/default.nix b/pkgs/tools/misc/rtx/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    sha256 = "sha256-w61ik1Tne7cO1Aez4aem3/UQfWjoCTnz+vR1YaaHDhY=";
> +  };
> +
> +  cargoSha256 = "sha256-PGq/LSM8bsNWRVDLLhaiEgaXIN+957HnF0SUx6M7Wus=";
> +
> +  # perl because: https://docs.rs/openssl/0.10.45/openssl/#vendored
> +  nativeBuildInputs = [ perl installShellFiles ];
> +  buildInputs = lib.optionals stdenvNoCC.isDarwin [ Security ];

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [ Security ];
```
stdenv is fine to use since we only evaluate it and don't build anything from it
