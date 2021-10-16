From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 16 Oct 2021 16:50:56 +0000
Message-ID: <141883.rc730286283@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r730286283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/6.2/default.nix b/pkgs/development/libraries/qt-6/6.2/default.nix
> @@ -0,0 +1,265 @@
> [...]
> +let
> +
> +  qtCompatVersion = srcs.qtbase.version;
> +
> +  stdenvActual = if stdenv.cc.isClang then llvmPackages_5.stdenv else stdenv;
> +
> +  mirror = "https://download.qt.io";
> +  srcs = import ./srcs.nix { inherit fetchurl; inherit mirror; } // {

```suggestion
  srcs = import ./srcs.nix { inherit fetchurl mirror; } // {
```
