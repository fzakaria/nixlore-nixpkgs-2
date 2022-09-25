From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangal: init at version 3.10.0
Date: Sun, 25 Sep 2022 16:11:08 +0000
Message-ID: <178002.rc979426562@nixpkgs.nixlore.dev>
In-Reply-To: <178002.rc979413078@nixpkgs.nixlore.dev>
References: <178002@nixpkgs.nixlore.dev> <178002.rc979413078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178002#discussion_r979426562
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mangal/default.nix b/pkgs/applications/misc/mangal/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, stdenv, buildGoModule, go_1_18, fetchFromGitHub, installShellFiles }:
> +
> +buildGoModule.override ({ go = go_1_18; }) rec {

The default go version is 1.17 and some of the libraries use features that are only supported by 1.18+ . That's why I'm using the override
