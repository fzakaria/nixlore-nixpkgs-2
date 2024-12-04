From: "boehs" <boehs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: on Darwin build machine, cross compiling to iOS simulator host fails with infinite recursion
Date: Wed, 04 Dec 2024 18:56:59 +0000
Message-ID: <177557.c2518301891@nixpkgs.nixlore.dev>
In-Reply-To: <177557@nixpkgs.nixlore.dev>
References: <177557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177557#issuecomment-2518301891
X-GitHub-Login: boehs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have an example file of this working? Getting the same error with:
```nix
{ pkgs ? import <nixpkgs> {}, pkgsCross ? pkgs.pkgsCross, target ? "macOS" }:

let
  platform = if target == "ios" then pkgsCross.iphone64 // {
    darwinSdkVersion = "11.0";
  }
  else pkgs;
  apple_sdk_11_0 = pkgs.darwin.apple_sdk_11_0;
in
platform.stdenv.mkDerivation rec {
  ...

  nativeBuildInputs = [
    ...
    apple_sdk_11_0
  ];

  buildInputs = with platform; [
    ...
    apple_sdk_11_0
  ];

  propagatedBuildInputs = with platform; [
    ....
    apple_sdk_11_0
  ];
```
