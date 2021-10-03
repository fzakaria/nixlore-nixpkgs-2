From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint.python.pkgs.octolapse: init at 0.4.1
Date: Sun, 03 Oct 2021 14:31:35 +0000
Message-ID: <136513.rc720837409@nixpkgs.nixlore.dev>
In-Reply-To: <136513.rc714732647@nixpkgs.nixlore.dev>
References: <136513@nixpkgs.nixlore.dev> <136513.rc714732647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136513#discussion_r720837409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/file-read-backwards/default.nix b/pkgs/development/python-modules/file-read-backwards/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildPythonPackage, fetchPypi, mock }:
> +
> +buildPythonPackage rec {
> +  pname = "file-read-backwards";
> +  version = "2.0.0";
> +
> +  src = fetchPypi {
> +    pname = builtins.replaceStrings ["-"] ["_"] pname;

There is no documentation for every little thing. lib sometimes has some extra sugar on top of the builtins like fetchurl and it is just easier to use lib everywhere because you don't need to think about anything. For replaceStrings lib and builtins are identical.
