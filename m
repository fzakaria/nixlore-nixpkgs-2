From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borealis-cursors: init at 2.0
Date: Wed, 27 Sep 2023 22:11:31 +0000
Message-ID: <256799.rc1339278171@nixpkgs.nixlore.dev>
In-Reply-To: <256799.patch.0c657bb16860@nixpkgs.nixlore.dev>
References: <256799@nixpkgs.nixlore.dev> <256799.patch.0c657bb16860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256799#discussion_r1339278171
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/borealis-cursors/package.nix b/pkgs/by-name/bo/borealis-cursors/package.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +}:
> +
> +stdenvNoCC.mkDerivation {

You should use `stdenvNoCC.mkDerivation(finalAttrs: { ` here, so that you can reuse the `version` attribute down in the `src` attribute.
