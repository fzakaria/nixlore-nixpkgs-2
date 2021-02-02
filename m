From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herbstluftwm: Add option to specify package
Date: Tue, 02 Feb 2021 13:11:45 +0000
Message-ID: <111312.c771624417@nixpkgs.nixlore.dev>
In-Reply-To: <111312@nixpkgs.nixlore.dev>
References: <111312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111312#issuecomment-771624417
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fdietze say you had a the following 2 channels defined:
```
~> sudo nix-channel --list                                                                                                                                                                                                                                 
nixos https://nixos.org/channels/nixos-20.09
unstable https://nixos.org/channels/nixos-unstable
```
You could add the following to your `configuration.nix` file:
```
{ config, pkgs, lib, ... }:
let
  nixosUnstable = import <nixosUnstable> {};
in
{
  nixpkgs.overlays = [
    (self: super: {
      herbstluftwm = unstable.herbstluftwm;
    })
  ];
}
```
This is one way you can utilize `overlays`.
