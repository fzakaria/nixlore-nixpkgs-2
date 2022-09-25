From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangal: init at version 3.10.0
Date: Sun, 25 Sep 2022 14:16:49 +0000
Message-ID: <178002.rc979413078@nixpkgs.nixlore.dev>
In-Reply-To: <178002.patch.b0c9efc83620@nixpkgs.nixlore.dev>
References: <178002@nixpkgs.nixlore.dev> <178002.patch.b0c9efc83620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178002#discussion_r979413078
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mangal/default.nix b/pkgs/applications/misc/mangal/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, stdenv, buildGoModule, go_1_18, fetchFromGitHub, installShellFiles }:
> +
> +buildGoModule.override ({ go = go_1_18; }) rec {

There is no need to override go_1_18, since is the default version used in nixpkgs
```suggestion
{ lib, stdenv, buildGoModule, fetchFromGitHub, installShellFiles }:

buildGoModule rec {
```
besides that, LGTM
