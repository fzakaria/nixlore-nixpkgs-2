From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxi-tools: init at 1.21
Date: Mon, 21 Dec 2020 02:00:51 +0000
Message-ID: <107227.rc546473984@nixpkgs.nixlore.dev>
In-Reply-To: <107227.patch.5c56cfd61b1f@nixpkgs.nixlore.dev>
References: <107227@nixpkgs.nixlore.dev> <107227.patch.5c56cfd61b1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107227#discussion_r546473984
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liblxi/default.nix b/pkgs/development/libraries/liblxi/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchFromGitHub
> +, pkgconfig, autoreconfHook
> +, libtirpc, rpcsvc-proto, avahi, libxml2
> +}:
> +
> +stdenv.mkDerivation {

It's not possible to access `version` in `fetchFromGitHub` otherwise.
```suggestion
stdenv.mkDerivation rec {
```
