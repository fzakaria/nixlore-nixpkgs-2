From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: 0.10.0 -> 0.11.1
Date: Sun, 27 Mar 2022 10:58:44 +0000
Message-ID: <162058.rc835888976@nixpkgs.nixlore.dev>
In-Reply-To: <162058.patch.684e2a445dd4@nixpkgs.nixlore.dev>
References: <162058@nixpkgs.nixlore.dev> <162058.patch.684e2a445dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162058#discussion_r835888976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
> @@ -1,19 +1,31 @@
> -{ lib, stdenv, fetchurl, fixDarwinDylibNames, which }:
> +{ lib, stdenv, fetchurl, fixDarwinDylibNames, which, fetchpatch
> +, enableShared ? !(stdenv.hostPlatform.isStatic)
> +, enableStatic ? stdenv.hostPlatform.isStatic

Are they exclusive?
