From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Wed, 24 Nov 2021 18:30:31 +0000
Message-ID: <126411.rc756337005@nixpkgs.nixlore.dev>
In-Reply-To: <126411.patch.1bf996c3b362@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.patch.1bf996c3b362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r756337005
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -110,6 +110,8 @@ qtModule {
>      # it fails when compiled with -march=sandybridge https://github.com/NixOS/nixpkgs/pull/59148#discussion_r276696940
>      # TODO: investigate and fix properly
>      "-march=westmere"
> +  ] ++ lib.optionals stdenv.isClang [

```suggestion
  ] ++ lib.optionals stdenv.cc.isClang [
```

```
error: attribute 'isClang' missing

       at /home/jon/.cache/nixpkgs-review/pr-126411/nixpkgs/pkgs/development/libraries/qt-5/modules/qtwebengine.nix:113:22:

          112|     "-march=westmere"
          113|   ] ++ lib.optionals stdenv.isClang [
             |                      ^
          114|     "-Wno-elaborated-enum-base"

       … while evaluating 'optionals'
```
