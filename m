From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifinePackages: update versions, refactor version generation
Date: Tue, 20 Sep 2022 20:37:48 +0000
Message-ID: <192041.rc975792986@nixpkgs.nixlore.dev>
In-Reply-To: <192041.patch.6de2d274fb51@nixpkgs.nixlore.dev>
References: <192041@nixpkgs.nixlore.dev> <192041.patch.6de2d274fb51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192041#discussion_r975792986
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/minecraft/optifine/update.py b/pkgs/tools/games/minecraft/optifine/update.py
> @@ -0,0 +1,63 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i python3 -p python3 python3.pkgs.requests python3.pkgs.lxml

`-p python3` shouldn't be required since python is already set as the interpreter, and you should make sure to use the current nixpkgs checkout to retrieve these packages.


This formatting also doesn't change the behaviour of anything but looks nicer IMO:
```suggestion
#!nix-shell -I nixpkgs=./. -p 'python3.withPackages(ps: with ps; [ requests lxml ])'
```
