From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sqlx-cli: fix darwin build
Date: Wed, 24 Mar 2021 12:55:43 +0000
Message-ID: <117443.rc600450469@nixpkgs.nixlore.dev>
In-Reply-To: <117443.patch.c187d3f0540f@nixpkgs.nixlore.dev>
References: <117443@nixpkgs.nixlore.dev> <117443.patch.c187d3f0540f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117443#discussion_r600450469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/sqlx-cli/default.nix b/pkgs/development/tools/rust/sqlx-cli/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, rustPlatform, fetchFromGitHub, pkg-config, openssl }:
> +{ stdenv, lib, rustPlatform, fetchFromGitHub, pkg-config, openssl, darwin }:

```suggestion
{ stdenv, lib, rustPlatform, fetchFromGitHub, pkg-config, openssl, SystemConfiguration. CoreFoundation, Security }:
```

and inherit them from top-level.nix.
