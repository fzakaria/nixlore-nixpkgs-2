From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt-5/modules/qtbase.nix: add configureFlags for cross
Date: Sat, 18 Mar 2023 15:51:21 +0000
Message-ID: <220313.rc1141039824@nixpkgs.nixlore.dev>
In-Reply-To: <220313.patch.9df57edac436@nixpkgs.nixlore.dev>
References: <220313@nixpkgs.nixlore.dev> <220313.patch.9df57edac436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220313#discussion_r1141039824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -224,6 +227,9 @@ stdenv.mkDerivation (finalAttrs: {
>      "-L" "${icu.out}/lib"
>      "-I" "${icu.dev}/include"
>      "-pch"
> +  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
> +    "-device ${qtPlatform stdenv.hostPlatform}"

```suggestion
    "-device ${qtPlatformCross stdenv.hostPlatform}"
```
