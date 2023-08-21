From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssl-proxy: init at 0.2.7
Date: Mon, 21 Aug 2023 18:11:45 +0000
Message-ID: <250584.rc1300478887@nixpkgs.nixlore.dev>
In-Reply-To: <250584.patch.40e39142c821@nixpkgs.nixlore.dev>
References: <250584@nixpkgs.nixlore.dev> <250584.patch.40e39142c821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250584#discussion_r1300478887
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ssl-proxy/default.nix b/pkgs/tools/networking/ssl-proxy/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenv, pkgs }:
> +pkgs.buildGo118Module {

no need to evaluate `pkgs` as a whole here, you can add buildGo118Module to the scope

```nix
{lib, stdenv, buildGo118Module}: buildGo118Module { ... }
```

edit: why is stdenv in the scope here? you don't seem to be using it
