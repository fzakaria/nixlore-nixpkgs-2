From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wait-for-it: init at unstable-2020-02-05
Date: Thu, 18 Jun 2020 22:44:54 +0000
Message-ID: <89493.rc442540807@nixpkgs.nixlore.dev>
In-Reply-To: <89493.rc442536058@nixpkgs.nixlore.dev>
References: <89493@nixpkgs.nixlore.dev> <89493.rc442536058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89493#discussion_r442540807
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wait-for-it/default.nix b/pkgs/tools/networking/wait-for-it/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, lib, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {

Sadly, I don't know if there is documentation for `stdenvNoCC`. It's basically `stdenv` but without an implicit dependency on `gcc`. This should reduce the amount of build dependencies needed to build this package from scratch.
