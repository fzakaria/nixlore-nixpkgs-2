From: "tmarkovski" <tmarkovski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trinsic-cli: init at 1.1.0
Date: Thu, 18 Nov 2021 12:49:31 +0000
Message-ID: <146458.rc752208848@nixpkgs.nixlore.dev>
In-Reply-To: <146458.rc752202363@nixpkgs.nixlore.dev>
References: <146458@nixpkgs.nixlore.dev> <146458.rc752202363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146458#discussion_r752208848
X-GitHub-Login: tmarkovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/trinsic-cli/default.nix b/pkgs/tools/admin/trinsic-cli/default.nix
> @@ -0,0 +1,42 @@
> +{ lib, stdenv, rustPlatform, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "trinsic-cli";
> +  version = "1.1.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/trinsic-id/sdk/releases/download/v${version}/${pname}-1.1.2.tar.gz";

Custom `build.rs` file removed, which depends on `protoc` compiler - only used as dev tool. The languages for other bindings are excluded in the `-nix` tarball and also a missing Cargo.lock was included. I uploaded some manual packages that fix these issues.
