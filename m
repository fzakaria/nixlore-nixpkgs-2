From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 16 Oct 2021 17:04:49 +0000
Message-ID: <141883.rc730287897@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r730287897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -0,0 +1,400 @@
> [...]
> +    "${lib.optionalString (!stdenv.hostPlatform.sse3Support)   "-no"}-sse3"
> +    "${lib.optionalString (!stdenv.hostPlatform.ssse3Support)  "-no"}-ssse3"
> +    "${lib.optionalString (!stdenv.hostPlatform.sse4_1Support) "-no"}-sse4.1"
> +    "${lib.optionalString (!stdenv.hostPlatform.sse4_2Support) "-no"}-sse4.2"
> +    "${lib.optionalString (!stdenv.hostPlatform.avxSupport)    "-no"}-avx"
> +    "${lib.optionalString (!stdenv.hostPlatform.avx2Support)   "-no"}-avx2"
> +    ]
> +

```suggestion
  [
    "-sse2"
    "${lib.optionalString (!stdenv.hostPlatform.sse3Support)   "-no"}-sse3"
    "${lib.optionalString (!stdenv.hostPlatform.ssse3Support)  "-no"}-ssse3"
    "${lib.optionalString (!stdenv.hostPlatform.sse4_1Support) "-no"}-sse4.1"
    "${lib.optionalString (!stdenv.hostPlatform.sse4_2Support) "-no"}-sse4.2"
    "${lib.optionalString (!stdenv.hostPlatform.avxSupport)    "-no"}-avx"
    "${lib.optionalString (!stdenv.hostPlatform.avx2Support)   "-no"}-avx2"
  ]
```
