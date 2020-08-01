From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qutebrowser: Renderer process crashed
Date: Sat, 01 Aug 2020 02:39:00 +0000
Message-ID: <94312.c667455863@nixpkgs.nixlore.dev>
In-Reply-To: <94312@nixpkgs.nixlore.dev>
References: <94312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94312#issuecomment-667455863
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a widespread issue with `fontconfig` on NixOS right now. Unfortunately I don't have a fix for you, but keep an eye on #73795 for more info.

In my config right now I'm cherry picking from `nixos-stable` as a temporary fix for a similar issue on `thunderbird`:
```nix
{ config, lib, pkgs, options, ... }:
let
  nixos-stable = import <nixos-stable> {};
in {
  environment.systemPackages = ( with pkgs; [
    git ag ...
  ] ) ++ ( with nixos-stable; [
    fontmatrix fontconfig thunderbird ...
  ] );
  ...
}
```
