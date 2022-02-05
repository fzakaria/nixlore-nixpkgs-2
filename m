From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: init package and module
Date: Sat, 05 Feb 2022 05:41:11 +0000
Message-ID: <156113.rc799991826@nixpkgs.nixlore.dev>
In-Reply-To: <156113.patch.82994c7808d6@nixpkgs.nixlore.dev>
References: <156113@nixpkgs.nixlore.dev> <156113.patch.82994c7808d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156113#discussion_r799991826
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rmfakecloud/default.nix b/pkgs/servers/rmfakecloud/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, fetchFromGitHub, buildGoModule }:
> +
> +buildGoModule rec {

two notes:
 - there's been a arms-long list of discussions about buildGoModules vs. buildGoPackage because buildGoModules duplicates all go dependencies/fixed output derivations are frowned upon, see https://github.com/NixOS/nixpkgs/issues/84826 
That being said, I don't think we should block on this as the new shiny solution (gomod2nix) isn't merged in nixpkgs yet
 - if you update to v0.0.6 (see next comment) you might need to switch to buildGo117Modules, I wasn't able to build  the latest release with go 1.16, but that might be related to the UI that I include in my local package
