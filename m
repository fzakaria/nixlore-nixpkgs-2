From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] check-esxi-hardware: refactor from python2 to python3
Date: Sun, 01 Nov 2020 09:45:14 +0000
Message-ID: <102282.rc515593991@nixpkgs.nixlore.dev>
In-Reply-To: <102282.patch.d44abad45021@nixpkgs.nixlore.dev>
References: <102282@nixpkgs.nixlore.dev> <102282.patch.d44abad45021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102282#discussion_r515593991
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/plugins/esxi.nix b/pkgs/servers/monitoring/plugins/esxi.nix
> @@ -1,18 +1,18 @@
> [...]
> +{ stdenv, fetchFromGitHub, python3Packages }:
>  
>  let
>    bName = "check_esxi_hardware";
>    pName = stdenv.lib.replaceStrings [ "_" ] [ "-" ] bName;
>  
> -in python2Packages.buildPythonApplication rec {
> +in python3Packages.buildPythonApplication rec {

There is an executable that is installed that has an extension, please remove the extension. Executables in `/bin` should not have any.
