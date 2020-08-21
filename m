From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] go, buildGoModule, buildGoPackage: default to go 1.15
Date: Fri, 21 Aug 2020 14:45:51 +0000
Message-ID: <95885.rc474744640@nixpkgs.nixlore.dev>
In-Reply-To: <95885.patch.1f51f9b0341e@nixpkgs.nixlore.dev>
References: <95885@nixpkgs.nixlore.dev> <95885.patch.1f51f9b0341e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95885#discussion_r474744640
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kpt/default.nix b/pkgs/applications/networking/cluster/kpt/default.nix
> @@ -1,6 +1,6 @@
> -{ buildGoModule, fetchFromGitHub, lib }:
> +{ buildGo114Module, fetchFromGitHub, lib }:
>  
> -buildGoModule rec {
> +buildGo114Module rec {

IMO the package should take in a buildGoModule. Set buildGoModule to buildGo114Module in the callPackage call in all-packages.nix.
