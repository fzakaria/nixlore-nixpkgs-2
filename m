From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-raze: fix darwin
Date: Thu, 27 May 2021 03:38:12 +0000
Message-ID: <124343.rc640264270@nixpkgs.nixlore.dev>
In-Reply-To: <124343.patch.b69f74e137ae@nixpkgs.nixlore.dev>
References: <124343@nixpkgs.nixlore.dev> <124343.patch.b69f74e137ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124343#discussion_r640264270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-raze/default.nix b/pkgs/development/tools/rust/cargo-raze/default.nix
> @@ -19,7 +19,7 @@ rustPlatform.buildRustPackage rec {
>    buildInputs = [ curl libgit2 openssl ]
>      ++ lib.optional stdenv.isDarwin Security;
>  
> -  doCheck = true;
> +  doCheck = ! stdenv.isDarwin;

```suggestion
  __darwinAllowLocalNetworking = true;
```

that should fix it.
