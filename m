From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.spacy_models: 2.3.0 -> 3.0.0
Date: Sun, 16 May 2021 21:16:59 +0000
Message-ID: <123208.rc633140493@nixpkgs.nixlore.dev>
In-Reply-To: <123208.patch.64e231087dbf@nixpkgs.nixlore.dev>
References: <123208@nixpkgs.nixlore.dev> <123208.patch.64e231087dbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123208#discussion_r633140493
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy-alignments/default.nix b/pkgs/development/python-modules/spacy-alignments/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    setuptools-rust
> +  ] ++ (with rustPlatform; [
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.rust.cargo
> +    rustPlatform.rust.rustc

since the with is there
```suggestion
  ] ++ (with rustPlatform; [
    cargoSetupHook
    rust.cargo
    rust.rustc
```
