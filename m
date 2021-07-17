From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: cleanup of "inherit version;"
Date: Sat, 17 Jul 2021 20:48:36 +0000
Message-ID: <130469.rc671742079@nixpkgs.nixlore.dev>
In-Reply-To: <130469@nixpkgs.nixlore.dev>
References: <130469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130469#discussion_r671742079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/wishbone-tool/default.nix b/pkgs/development/tools/misc/wishbone-tool/default.nix
> @@ -1,19 +1,16 @@
>  { lib, fetchFromGitHub, rustPlatform, libusb-compat-0_1 }:
>  
> -let
> +rustPlatform.buildRustPackage rec {
> +  pname = "wishbone-tool";
>    version = "0.6.9";
> -  src = fetchFromGitHub {
> +  github = fetchFromGitHub {

this should stay in the let in but I think we should keep the variable rename for clarity.
