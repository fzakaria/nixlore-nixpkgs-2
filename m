From: "peacememories" <peacememories@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avr-gcc crashes because of -iframework option on macos
Date: Wed, 09 Aug 2023 21:32:33 +0000
Message-ID: <248206.c1672180908@nixpkgs.nixlore.dev>
In-Reply-To: <248206@nixpkgs.nixlore.dev>
References: <248206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248206#issuecomment-1672180908
X-GitHub-Login: peacememories
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For additional context, I ran into this while trying to [create an arduino rust project](https://blog.logrocket.com/complete-guide-running-rust-arduino/#new-arduino-project). I am using the following `shell.nix`:
```nix
{pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
  nativeBuildInputs = with pkgs; [
    rustup
    pkgsCross.avr.buildPackages.gcc
  ];
}
```
