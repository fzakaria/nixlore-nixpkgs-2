From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] go, buildGoModule, buildGoPackage: default to go 1.15
Date: Fri, 21 Aug 2020 14:52:19 +0000
Message-ID: <95885.rc474748413@nixpkgs.nixlore.dev>
In-Reply-To: <95885.rc474744640@nixpkgs.nixlore.dev>
References: <95885@nixpkgs.nixlore.dev> <95885.rc474744640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95885#discussion_r474748413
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

I prefer it for the following reasons:
- A quick scan of all-packages can tell us what packages take what.
- Override calls in people's overlays outside nixpkgs will work before/after having changed the version.
