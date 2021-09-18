From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint.python.pkgs.octolapse: init at 0.4.1
Date: Sat, 18 Sep 2021 10:53:25 +0000
Message-ID: <136513.rc711574045@nixpkgs.nixlore.dev>
In-Reply-To: <136513@nixpkgs.nixlore.dev>
References: <136513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136513#discussion_r711574045
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/file_read_backwards/default.nix b/pkgs/development/python-modules/file_read_backwards/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, buildPythonPackage, fetchPypi, mock }:
> +
> +buildPythonPackage rec {
> +  pname = "file-read-backwards";
> +  version = "2.0.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;

It turns out that the project's maintainer uploads files with an incorrect name (using underscores, see [list of files in pypi](https://pypi.org/project/file-read-backwards/2.0.0/#files)).

Maybe do this:
```suggestion
    pname = builtins.replaceStrings ["-"] ["_"] pname;
    inherit version;
```
