From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghcHEAD: 9.7.20230406 -> 9.7.20230505
Date: Tue, 09 May 2023 09:13:59 +0000
Message-ID: <230688.rc1188360678@nixpkgs.nixlore.dev>
In-Reply-To: <230688.patch.84573e6c79b2@nixpkgs.nixlore.dev>
References: <230688@nixpkgs.nixlore.dev> <230688.patch.84573e6c79b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230688#discussion_r1188360678
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/hadrian/default.nix b/pkgs/development/tools/haskell/hadrian/default.nix
> @@ -35,6 +35,7 @@ mkDerivation {
>    executableHaskellDepends = [
>      base bytestring Cabal containers directory extra filepath mtl
>      parsec shake text transformers unordered-containers
> +    cryptohash-sha256 base16-bytestring

These conditionals are inevitable anyways and this should prevent an unnecessary rebuild of GHC 9.6.

```suggestion
  ] ++ lib.optionals (lib.versionAtLeast ghcVersion "9.7") [
    cryptohash-sha256 base16-bytestring
```
