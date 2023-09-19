From: "flexwie" <flexwie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: azure-cli
Date: Tue, 19 Sep 2023 10:49:46 +0000
Message-ID: <256050.c1725268568@nixpkgs.nixlore.dev>
In-Reply-To: <256050@nixpkgs.nixlore.dev>
References: <256050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256050#issuecomment-1725268568
X-GitHub-Login: flexwie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @kirillrdy, thanks for your fast reply!

Unstable is not building for me:
```
{ pkgs ? import <nixos-unstable> {} }:
pkgs.mkShell {
  buildInputs = [
    pkgs.azure-cli
  ];
}
```
where `nixos-unstable` is `https://nixos.org/channels/nixos-unstable`.

Using 9b331a0 works!
```
{ pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/9b331a0ae55afbaeb3369d2e36c397b981c5ff28.tar.gz") {} }:
pkgs.mkShell {
  buildInputs = [
    pkgs.azure-cli
  ];
}
```
Could it be something in my config? I just recently switched to nix and home-manager and am still trying to figure everything out.
