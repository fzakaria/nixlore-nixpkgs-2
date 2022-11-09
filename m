From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: 6.26.06 -> 6.26.08
Date: Wed, 09 Nov 2022 19:22:43 +0000
Message-ID: <200412.rc1018329556@nixpkgs.nixlore.dev>
In-Reply-To: <200412.patch.d474e39f7d57@nixpkgs.nixlore.dev>
References: <200412@nixpkgs.nixlore.dev> <200412.patch.d474e39f7d57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200412#discussion_r1018329556
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -125,6 +127,8 @@ stdenv.mkDerivation rec {
>      # Eliminate impure reference to /System/Library/PrivateFrameworks
>      substituteInPlace core/CMakeLists.txt \
>        --replace "-F/System/Library/PrivateFrameworks" ""
> +  '' + lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11" && stdenv.isDarwin) ''

Though `stdenv.hostPlatform.darwinMinVersion` still evaluates to a string on Linux, it sounds more sensible to check `stdenv.isDarwin` first and then Darwin-specific conditions.

```suggestion
  '' + lib.optionalString (stdenv.isDarwin && lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") ''
```
