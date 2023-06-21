From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] slipstream: init at 1.9.1
Date: Wed, 21 Jun 2023 13:05:59 +0000
Message-ID: <237651.rc1236970718@nixpkgs.nixlore.dev>
In-Reply-To: <237651.patch.a103593b3bb8@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev> <237651.patch.a103593b3bb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651#discussion_r1236970718
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/slipstream/default.nix b/pkgs/tools/games/slipstream/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, fetchFromGitHub, stdenv, makeWrapper, buildMaven, maven, jdk8 }:
> +let
> +  settings = (buildMaven ./project-info.json).settings;

Maven packages in nixpkgs are built using `maven.buildMavenPackage` (aka double invocation) these days. You might want to check out [this package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/keycloak/scim-keycloak-user-storage-spi/default.nix) as an example.
