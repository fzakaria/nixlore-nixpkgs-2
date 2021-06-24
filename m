From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-21.05] cherrytree: 0.39.4 -> 0.99.37
Date: Thu, 24 Jun 2021 10:29:04 +0000
Message-ID: <127714.c867525871@nixpkgs.nixlore.dev>
In-Reply-To: <127714@nixpkgs.nixlore.dev>
References: <127714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127714#issuecomment-867525871
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cicildihar You can mix & match packages from different channels without fetchTarball / flakes: You can stay on nixos-21.05 for most of your system but with specific packages from the nixos-unstable channel.
```sh
nix-channel --add https://nixos.org/channels/nixos-unstable nixos-unstable
nix-channel --update
```
```nix
# configuration.nix
{ pkgs, ... }:

let
  pkgs-unstable = import <nixpkgs-unstable> { };
in
{
  # All your other config stuff
  
  environment.systemPackages = (with pkgs; [
    firefox
    wget
    # ...
  ]) ++ (with pkgs-unstable; [
    cherrytree
  ]);
}
```
You can ask around on the Matrix/Discord/etc servers if you need help with that, I'm sure someone will help you out.
