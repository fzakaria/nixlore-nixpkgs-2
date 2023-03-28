From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: add aarch64-linux support
Date: Tue, 28 Mar 2023 19:58:03 +0000
Message-ID: <223607.rc1151092518@nixpkgs.nixlore.dev>
In-Reply-To: <223607.patch.716892066a14@nixpkgs.nixlore.dev>
References: <223607@nixpkgs.nixlore.dev> <223607.patch.716892066a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223607#discussion_r1151092518
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
> @@ -14,13 +14,20 @@
> [...]
> -stdenv.mkDerivation rec {
> +let
> +  platform = if (stdenv.targetPlatform.isAarch64 && stdenv.targetPlatform.isLinux)
> +             then "linux-arm64"
> +             else "linux-x64";
> +  checksum = if (stdenv.targetPlatform.isAarch64 && stdenv.targetPlatform.isLinux)
> +             then "sha256-gcf/MJ5aNUPoH6qz0n9vjviTec1rcxB0UzF+++6bUTs="
> +             else "sha256-26mkizwkF0qPX2+0rkjep28ZuNlLGPljCvVO73t34Lk=";

Nice addition. Just some suggestions to make this a bit more correct and nicer for users when their platform is unsupported:

Instead of `targetPlatform`, could you use `hostPlatform`? `target` would only be relevant for compilers.

Instead of `if then else`, could you use a lookup table with an error message? Something like:

```nix
let
  allBinaries = {
    x86_64-linux = {
      platform = "linux-x64";
      checksum = ...;
    };
  };
  inherit (stdenv.hostPlatform) system;
  binaries = allBinaries.${system} or (throw "cypress: No binaries available for system ${system}");
  inherit (binaries) platform checksum;
```
