From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: fix cpu impurity
Date: Fri, 21 Oct 2022 14:22:02 +0000
Message-ID: <197046.rc1001850153@nixpkgs.nixlore.dev>
In-Reply-To: <197046.patch.6674d1f42002@nixpkgs.nixlore.dev>
References: <197046@nixpkgs.nixlore.dev> <197046.patch.6674d1f42002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197046#discussion_r1001850153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ncdu/default.nix b/pkgs/tools/misc/ncdu/default.nix
> @@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
>  
>    PREFIX = placeholder "out";
>  
> +  ZIG_FLAGS = "-Drelease-safe -Dcpu=baseline"; # see https://github.com/NixOS/nixpkgs/issues/169461

Please also add a short comment why we do this in addition to the link.
