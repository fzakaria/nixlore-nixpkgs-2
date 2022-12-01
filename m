From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 15.6.0 -> 15.6.1
Date: Thu, 01 Dec 2022 04:45:25 +0000
Message-ID: <203868.c1333164719@nixpkgs.nixlore.dev>
In-Reply-To: <203868@nixpkgs.nixlore.dev>
References: <203868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203868#issuecomment-1333164719
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ruby Gems are failing to build with the following error:
```shell
[root@nixos:~/nixpkgs]# nix-build -A pkgs.gitlab
error: attribute 'source' missing

       at /root/nixpkgs/pkgs/development/ruby-modules/bundled-common/functions.nix:88:14:

           87|     inherit ruby;
           88|     inherit (attrs.source) type;
             |              ^
           89|     source = removeAttrs attrs.source ["type"];
(use '--show-trace' to show detailed location information)
```
