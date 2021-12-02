From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcpuid: fix cross compilation to NetBSD
Date: Thu, 02 Dec 2021 13:42:04 +0000
Message-ID: <148258.rc761102355@nixpkgs.nixlore.dev>
In-Reply-To: <148258.rc761099723@nixpkgs.nixlore.dev>
References: <148258@nixpkgs.nixlore.dev> <148258.rc761099723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148258#discussion_r761102355
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/libcpuid/default.nix b/pkgs/tools/misc/libcpuid/default.nix
> @@ -14,6 +14,13 @@ stdenv.mkDerivation rec {
>    patches = [
>      # Work around https://github.com/anrieff/libcpuid/pull/102.
>      ./stdint.patch
> +  ] ++ lib.optional stdenv.hostPlatform.isNetBSD [

Right, that works here.
