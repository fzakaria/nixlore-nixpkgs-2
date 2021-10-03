From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.9 doesn't detect libraries installed using withPackages
Date: Sun, 03 Oct 2021 05:16:16 +0000
Message-ID: <140174.c932865205@nixpkgs.nixlore.dev>
In-Reply-To: <140174@nixpkgs.nixlore.dev>
References: <140174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140174#issuecomment-932865205
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use home-manager though
I ran `home-manager switch` with below `home.nix` in vm
```nix
{ config, pkgs, ... }: 
let 
  unstable = import <nixpkgs-unstable> {}; 
  my-python-packages = python-packages: with python-packages; [
    pandas
    requests
  ];
  python-with-my-packages = unstable.python3.withPackages my-python-packages;
in {
  programs.home-manager.enable = true;
  home.username = "root";
  home.homeDirectory = "/root";
  home.packages = [
    python-with-my-packages
  ];
  home.stateVersion = "21.11";
}
```
I can still import requests
```
[root@nixos:~]# python3
Python 3.9.6 (default, Jun 28 2021, 08:57:49) 
[GCC 10.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import requests
>>> 
```
