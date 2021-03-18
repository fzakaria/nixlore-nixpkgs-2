From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: fix build on darwin
Date: Thu, 18 Mar 2021 14:21:23 +0000
Message-ID: <116537.rc596917108@nixpkgs.nixlore.dev>
In-Reply-To: <116537.patch.18ff588551b1@nixpkgs.nixlore.dev>
References: <116537@nixpkgs.nixlore.dev> <116537.patch.18ff588551b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116537#discussion_r596917108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/generic.nix b/pkgs/development/tools/rust/rust-analyzer/generic.nix
> @@ -22,8 +23,11 @@ rustPlatform.buildRustPackage {
> [...]
>  
> -  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin
> -    [ darwin.apple_sdk.frameworks.CoreServices ];
> +  buildInputs = lib.optionals stdenv.isDarwin
> +  [
> +    CoreServices
> +    libiconv
> +  ];

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [
    CoreServices
    libiconv
  ];
```
