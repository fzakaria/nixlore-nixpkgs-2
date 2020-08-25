From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godu: init at 1.3.0
Date: Tue, 25 Aug 2020 15:05:26 +0000
Message-ID: <96282.rc476521643@nixpkgs.nixlore.dev>
In-Reply-To: <96282.patch.128e0ec04b84@nixpkgs.nixlore.dev>
References: <96282@nixpkgs.nixlore.dev> <96282.patch.128e0ec04b84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96282#discussion_r476521643
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/godu/default.nix b/pkgs/tools/misc/godu/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  pname = "godu";
> +  version = "1.3.0";
> +  rev = "v${version}";

Only seems to be used by `fetchFromGitHub`. If so, this should just be an attribute of `fetchFromGitHub` to keep the builder's environment clean.
