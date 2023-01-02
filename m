From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shim: init at 15.7
Date: Mon, 02 Jan 2023 22:47:49 +0000
Message-ID: <208808.rc1060204758@nixpkgs.nixlore.dev>
In-Reply-To: <208808.rc1060202234@nixpkgs.nixlore.dev>
References: <208808@nixpkgs.nixlore.dev> <208808.rc1060202234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208808#discussion_r1060204758
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/shim/default.nix b/pkgs/tools/misc/shim/default.nix
> @@ -0,0 +1,55 @@
> +{ stdenv, fetchFromGitHub, lib, elfutils, vendorCertFile ? null
> +, defaultLoader ? null, ... }:
> +
> +let
> +  gnu-efi-src = fetchFromGitHub {

I can't just use the gnu-efi as dependency as we need access to the source and a very particular version of it as the API changes.
It needs to bump with the upgrades of the shim.
