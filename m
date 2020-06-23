From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix does not fetch packages from the binary cache
Date: Tue, 23 Jun 2020 09:51:14 +0000
Message-ID: <91338.c648036105@nixpkgs.nixlore.dev>
In-Reply-To: <91338@nixpkgs.nixlore.dev>
References: <91338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91338#issuecomment-648036105
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do have one override but it's for R, that shouldn't effect it, right?
```
{ config, pkgs, ... }:
with pkgs;
let
        R-packages = rWrapper.override{ packages = with rPackages; [ rmarkdown ]; };
in
{
	environment.systemPackages = with pkgs; [
             ...
```
[File link: github.com/josephtheengineer/config](https://github.com/josephtheengineer/config/tree/master/nixos)
