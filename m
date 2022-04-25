From: "rbozan" <rbozan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: react-native-debugger doesn't work (missing libdrm and more)
Date: Mon, 25 Apr 2022 11:59:30 +0000
Message-ID: <158478.c1108479170@nixpkgs.nixlore.dev>
In-Reply-To: <158478@nixpkgs.nixlore.dev>
References: <158478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158478#issuecomment-1108479170
X-GitHub-Login: rbozan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following fixed it for me, but I'm not sure how to package it:
```nixos
{ pkgs ? import <nixpkgs> { } }:
pkgs.mkShell {
  nativeBuildInputs = with pkgs; [ libdrm libxkbcommon mesa ];

  LD_LIBRARY_PATH = "${pkgs.libdrm}/lib:${pkgs.libxkbcommon}/lib:${pkgs.mesa}/lib:$LD_LIBRARY_PATH";
}
```
