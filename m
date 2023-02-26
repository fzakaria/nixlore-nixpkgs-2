From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh 1.6.2 -> 1.8.0
Date: Sun, 26 Feb 2023 15:32:54 +0000
Message-ID: <217459.rc1118106341@nixpkgs.nixlore.dev>
In-Reply-To: <217459.rc1117865251@nixpkgs.nixlore.dev>
References: <217459@nixpkgs.nixlore.dev> <217459.rc1117865251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217459#discussion_r1118106341
X-GitHub-Login: NickCao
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

So roughly how many unused packages (measured in disk space)? Having to manually generate a lock file would greatly increase the burden of maintenance.
