From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groestlcoin: 24.0.1 -> 25.0
Date: Sat, 10 Jun 2023 12:11:46 +0000
Message-ID: <236499.rc1225324425@nixpkgs.nixlore.dev>
In-Reply-To: <236499.patch.ee693fa326d3@nixpkgs.nixlore.dev>
References: <236499@nixpkgs.nixlore.dev> <236499.patch.ee693fa326d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236499#discussion_r1225324425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35971,6 +35971,7 @@ with pkgs;
>    go-exploitdb = callPackage ../tools/security/go-exploitdb { };
>  
>    groestlcoin  = libsForQt5.callPackage ../applications/blockchains/groestlcoin {
> +    stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;

```suggestion
    stdenv = darwin.apple_sdk_11_0.stdenv;
```
for linux that variable is equal to stdenv.
