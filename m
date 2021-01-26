From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.6.0 -> 3.8.0
Date: Tue, 26 Jan 2021 16:27:52 +0000
Message-ID: <110652.rc564649867@nixpkgs.nixlore.dev>
In-Reply-To: <110652.rc563695148@nixpkgs.nixlore.dev>
References: <110652@nixpkgs.nixlore.dev> <110652.rc563695148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110652#discussion_r564649867
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, fetchFromGitHub, buildGoModule, makeWrapper, runCommand
>  , moreutils, jq, git, zip, rsync, pkg-config, yarn, python2
> -, nodejs-12_x, libsecret, xorg, ripgrep, nettools }:
> +, nodejs-12_x, libsecret, xorg, ripgrep, darwin}:

Definitely, would you mind sharing an example of how to make it work? I'm pretty new to building packages on Darwin. When I did the following, then ran `nix-build ~/repos/nixpkgs -A code-server`, it errored with `error: anonymous function at /Users/derek/repos/nixpkgs/pkgs/servers/code-server/default.nix:1:1 called without required argument 'AppKit'`. 
```suggestion
, nodejs-12_x, libsecret, xorg, ripgrep, AppKit, Cocoa, Security, cctools}:
```
