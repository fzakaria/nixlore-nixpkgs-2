From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uftpd: init at 2.15
Date: Fri, 01 Sep 2023 22:14:53 +0000
Message-ID: <252836.rc1313584264@nixpkgs.nixlore.dev>
In-Reply-To: <252836.rc1313555512@nixpkgs.nixlore.dev>
References: <252836@nixpkgs.nixlore.dev> <252836.rc1313555512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252836#discussion_r1313584264
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuev/default.nix b/pkgs/development/libraries/libuev/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libuev";
> +  version = "2.4.0";
> +  src = fetchFromGitHub ({
> +    owner = "troglobit";
> +    repo = pname;

Because this value will not change, therefore there is no need to create this dependency between the lines 4 and 8.

Nix is not a macro substitution language. There is no benefit in creating such dependency links around the code.
