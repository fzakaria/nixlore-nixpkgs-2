From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] slipstream: init at 1.9.1
Date: Mon, 19 Jun 2023 23:54:26 +0000
Message-ID: <237651.rc1234560510@nixpkgs.nixlore.dev>
In-Reply-To: <237651.rc1233082618@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev> <237651.rc1233082618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651#discussion_r1234560510
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/slipstream/default.nix b/pkgs/tools/games/slipstream/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, fetchFromGitHub, stdenv, makeWrapper, buildMaven, maven, jdk8 }:
> +let
> +  settings = (buildMaven ./project-info.json).settings;
> +  jdk = jdk8;
> +in
> +stdenv.mkDerivation rec {

Ah, thank you! The finalAttrs pattern is a million times better! :) I've struggled with overriding the source version of other packages before so am very happy to implement this pattern - and thank you for the feedback!
