From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt, nex: init at unstable
Date: Tue, 01 Nov 2022 22:33:07 +0000
Message-ID: <198963.rc1010963383@nixpkgs.nixlore.dev>
In-Reply-To: <198963.patch.9025e3da4c14@nixpkgs.nixlore.dev>
References: <198963@nixpkgs.nixlore.dev> <198963.patch.9025e3da4c14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198963#discussion_r1010963383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/nex/default.nix b/pkgs/development/tools/parsing/nex/default.nix
> @@ -0,0 +1,25 @@
> +{ buildGoPackage, fetchFromGitHub, lib }:
> +let
> +  rev = "1a3320dab988372f8910ccc838a6a7a45c8980ff";
> +in
> +buildGoPackage rec {
> +  pname = "nex";
> +  version = "0.0.0-20210330102341-${builtins.substring 0 12 rev}";

Please use the unstable version format. We do not need the commit hash in version.
