From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pkg/swiftlint
Date: Thu, 18 Jul 2024 17:54:31 +0000
Message-ID: <250032.rc1683267012@nixpkgs.nixlore.dev>
In-Reply-To: <250032.patch.c280d51d4333@nixpkgs.nixlore.dev>
References: <250032@nixpkgs.nixlore.dev> <250032.patch.c280d51d4333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250032#discussion_r1683267012
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/swiftlint/default.nix b/pkgs/development/tools/swiftlint/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, lib, fetchzip }:
> +
> +stdenv.mkDerivation rec {

Use of `finalAttrs` is generally preferred over `rec` (remember to close the newly opened parenthesis)
```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
