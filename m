From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alfis: 0.6.5 -> 0.6.9
Date: Sat, 13 Nov 2021 12:41:51 +0000
Message-ID: <138103.rc748720020@nixpkgs.nixlore.dev>
In-Reply-To: <138103.patch.cfc583ddcd48@nixpkgs.nixlore.dev>
References: <138103@nixpkgs.nixlore.dev> <138103.patch.cfc583ddcd48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138103#discussion_r748720020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/alfis/default.nix b/pkgs/applications/blockchains/alfis/default.nix
> @@ -1,25 +1,29 @@
>  { stdenv, lib, fetchFromGitHub, rustPlatform, pkg-config
> +, Security
>  , withGui ? true, webkitgtk, Cocoa, WebKit
>  }:
> -
> +let
> +  cargoFlags = [

Alternative to that would be doing ``cargoTestFlags = cargoBuildFlags;``.
