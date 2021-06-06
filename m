From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.fix: 20130611 -> 20201120
Date: Sun, 06 Jun 2021 04:50:58 +0000
Message-ID: <125809.rc646073127@nixpkgs.nixlore.dev>
In-Reply-To: <125809.patch.f29025d885e1@nixpkgs.nixlore.dev>
References: <125809@nixpkgs.nixlore.dev> <125809.patch.f29025d885e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125809#discussion_r646073127
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/fix/default.nix b/pkgs/development/ocaml-modules/fix/default.nix
> @@ -2,12 +2,13 @@
>  
>  assert lib.versionAtLeast (lib.getVersion ocaml) "3.12";
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {

Please use `buildDunePackage`.
