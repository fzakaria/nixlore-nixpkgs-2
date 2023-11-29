From: "jmastr" <jmastr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: xwayland video bridge
Date: Wed, 29 Nov 2023 07:38:19 +0000
Message-ID: <222741.c1831366494@nixpkgs.nixlore.dev>
In-Reply-To: <222741@nixpkgs.nixlore.dev>
References: <222741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222741#issuecomment-1831366494
X-GitHub-Login: jmastr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FredM7 I guess you jsut want to "cherry-pick" xwaylandvideobridge from unstable, but the rest of your system follows e.g. stable by default?

First you add unstable channel if not already done and refresh the package definitions:
```
$ sudo nix-channel --add https://nixos.org/channels/nixos-unstable nixos-unstable
$ sudo nix-channel --update
```
Import it in your configuration.nix:
```
{ config, lib, pkgs, ... }:

let
  unstable = import <nixos-unstable> { config = { allowUnfree = true; }; };
...
```
And then you add it to your systemPackages via `unstable.xwaylandvideobridge`.
