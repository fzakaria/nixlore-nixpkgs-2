From: "zbioe" <zbioe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kumactl: init at 1.3.1
Date: Wed, 27 Oct 2021 16:32:41 +0000
Message-ID: <141858.rc737650790@nixpkgs.nixlore.dev>
In-Reply-To: <141858.rc736946677@nixpkgs.nixlore.dev>
References: <141858@nixpkgs.nixlore.dev> <141858.rc736946677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141858#discussion_r737650790
X-GitHub-Login: zbioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kumactl/default.nix b/pkgs/applications/networking/cluster/kumactl/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, fetchFromGitHub, buildGoModule }:
> +let
> +  version = "1.3.1";
> +  pname = "kumactl";
> +  home = "github.com/kumahq/kuma";
> +in buildGoModule {
> +  inherit pname version;
> +  src = fetchFromGitHub {

changed but version still in let, because it will be used many times in code. could be like that?
