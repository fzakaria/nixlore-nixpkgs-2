From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openethereum: 3.2.5 -> 3.2.6
Date: Tue, 18 May 2021 08:53:15 +0000
Message-ID: <123159.rc634180045@nixpkgs.nixlore.dev>
In-Reply-To: <123159.rc633962948@nixpkgs.nixlore.dev>
References: <123159@nixpkgs.nixlore.dev> <123159.rc633962948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123159#discussion_r634180045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/openethereum/default.nix b/pkgs/applications/blockchains/openethereum/default.nix
> @@ -12,16 +12,16 @@
>  
>  rustPlatform.buildRustPackage.override { stdenv = stdenv; } rec {

```suggestion
rustPlatform.buildRustPackage.override { stdenv = stdenv = llvmPackages_12.stdenv; } rec {
```

I would propose to at least do this because otherwise it isn't clear whats happening here.
