From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifinePackages: update versions, refactor version generation
Date: Wed, 21 Sep 2022 06:23:09 +0000
Message-ID: <192041.rc976078583@nixpkgs.nixlore.dev>
In-Reply-To: <192041.rc975792986@nixpkgs.nixlore.dev>
References: <192041@nixpkgs.nixlore.dev> <192041.rc975792986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192041#discussion_r976078583
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/minecraft/optifine/update.py b/pkgs/tools/games/minecraft/optifine/update.py
> @@ -0,0 +1,63 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i python3 -p python3 python3.pkgs.requests python3.pkgs.lxml

`nix-shell` seems to be having a bad time with the spaces... I have thought about this also when writing the script initially but decided it's not worth the trouble.
```
error: syntax error, unexpected invalid token

       at «string»:1:107:

            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ ('python3.withPackages(ps:) (with) (ps;) ([) (requests) (lxml) (])') ]; } ""
             |                                                                                                           ^
```
