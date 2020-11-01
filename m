From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haxor-news: use python3, fix build
Date: Sun, 01 Nov 2020 22:47:19 +0000
Message-ID: <102391.rc515682905@nixpkgs.nixlore.dev>
In-Reply-To: <102391.patch.09608d2a0c22@nixpkgs.nixlore.dev>
References: <102391@nixpkgs.nixlore.dev> <102391.patch.09608d2a0c22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102391#discussion_r515682905
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/haxor-news/default.nix b/pkgs/applications/misc/haxor-news/default.nix
> @@ -1,20 +1,33 @@
> -{ stdenv, python, fetchpatch }:
> -
> -with python.pkgs;
> +{ stdenv, fetchFromGitHub, python3, fetchpatch }:
> +
> +
> +let
> +  py = python3.override {

Don't forget the `self = py;`. Won't matter in this case though.
