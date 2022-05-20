From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] treewide: start marking packages broken
Date: Fri, 20 May 2022 18:14:48 +0000
Message-ID: <173671.rc878425002@nixpkgs.nixlore.dev>
In-Reply-To: <173671.rc878127070@nixpkgs.nixlore.dev>
References: <173671@nixpkgs.nixlore.dev> <173671.rc878127070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173671#discussion_r878425002
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awless/default.nix b/pkgs/tools/virtualization/awless/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, buildGoPackage, fetchFromGitHub }:
> +{ stdenv, lib, buildGoPackage, fetchFromGitHub }:
>  
>  buildGoPackage rec {
>    pname = "awless";

The dependencies are super old and who knows what vulnerabilities are in there since most scanners dont consume dep format

There are packages that have had commits in the last 2 years we've dropped as unmaintained, this one is almost 4

If someone wants to migrate it to go modules and update the dependencies then sure
