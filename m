From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint.python.pkgs.octolapse: init at 0.4.1
Date: Sun, 26 Sep 2021 09:11:21 +0000
Message-ID: <136513.rc716171658@nixpkgs.nixlore.dev>
In-Reply-To: <136513.rc714732647@nixpkgs.nixlore.dev>
References: <136513@nixpkgs.nixlore.dev> <136513.rc714732647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136513#discussion_r716171658
X-GitHub-Login: illustris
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

I remember someone saying something about lib enabling reflection, but I can't find it any more. @SuperSandro2000 can you point me to any documentation / discussion about why lib is preferred over builtins here?
