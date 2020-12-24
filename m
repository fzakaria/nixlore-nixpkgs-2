From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs is a mess
Date: Thu, 24 Dec 2020 16:57:13 +0000
Message-ID: <107539.c750927047@nixpkgs.nixlore.dev>
In-Reply-To: <107539@nixpkgs.nixlore.dev>
References: <107539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107539#issuecomment-750927047
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I might be missing something, but if everything that's not a package is going to be overlaid back into pkgs, what's the point of adding a layer of indirection?

I would still want to access non-packages when importing nixpkgs directly. For example:
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.lib
```
**EDIT:** Would the set that only contains packages be available through `pkgs.pkgs`? Would something like `pkgs.pkgsi686Linux` also only have packages?
