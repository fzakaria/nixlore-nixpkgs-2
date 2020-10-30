From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cshatag: init at 2019-12-03
Date: Fri, 30 Oct 2020 08:11:20 +0000
Message-ID: <102102.rc514929856@nixpkgs.nixlore.dev>
In-Reply-To: <102102.rc514645558@nixpkgs.nixlore.dev>
References: <102102@nixpkgs.nixlore.dev> <102102.rc514645558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102102#discussion_r514929856
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cshatag/default.nix b/pkgs/os-specific/linux/cshatag/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, buildGoPackage, fetchFromGitHub, attr }:
> +
> +buildGoPackage rec {

`buildGoModule` builds a Go module, but this isn't one. This package has only two dependencies, so deps.nix cluttering Nixpkgs isn't much of a concern, here.
Also see https://github.com/NixOS/nixpkgs/issues/84826 for the downsides of `buildGoModule`.
