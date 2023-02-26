From: "undefined-moe" <undefined-moe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh 1.6.2 -> 1.8.0
Date: Sun, 26 Feb 2023 15:19:37 +0000
Message-ID: <217459.rc1118104076@nixpkgs.nixlore.dev>
In-Reply-To: <217459.rc1117865251@nixpkgs.nixlore.dev>
References: <217459@nixpkgs.nixlore.dev> <217459.rc1117865251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217459#discussion_r1118104076
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mongosh/default.nix b/pkgs/development/tools/mongosh/default.nix
> @@ -1,15 +1,18 @@
> [...]
> -in
> -nodePackages.mongosh.override {
> -  passthru.tests.version = testers.testVersion {
> -    package = mongosh;
> +buildNpmPackage rec {
> +  pname = "mongosh";
> +  version = "1.7.1";
> +  src = fetchzip {

This lockfile is not for mongosh package, it contains all dependencies used in the whole workspace, which contains lots of unused packages.
