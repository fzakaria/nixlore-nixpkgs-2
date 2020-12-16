From: "pnelson" <pnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextdns: add package override option
Date: Wed, 16 Dec 2020 11:18:10 +0000
Message-ID: <107005.c746129732@nixpkgs.nixlore.dev>
In-Reply-To: <107005@nixpkgs.nixlore.dev>
References: <107005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107005#issuecomment-746129732
X-GitHub-Login: pnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those that stumble across this because their NextDNS version is out of date, please follow this minimal example adapted from https://gist.github.com/LnL7/e645b9075933417e7fd8f93207787581.
```nix
{ config, pkgs, ... }:

let
  # sudo nix-channel --add http://nixos.org/channels/nixpkgs-unstable nixpkgs-unstable
  # sudo nix-channel --update nixpkgs-unstable
  unstable = import <nixpkgs-unstable> {};
in {
  nixpkgs.overlays = [ (self: super: {
    nextdns = unstable.nextdns;
  }) ];
}
```
Maybe something like this would be useful to add to the [wiki](https://nixos.wiki/wiki/Overlays). This seems like a common use case that isn't covered.
