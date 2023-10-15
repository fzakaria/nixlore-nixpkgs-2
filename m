From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imgtool: init at 1.10.0
Date: Sun, 15 Oct 2023 16:15:02 +0000
Message-ID: <258858.rc1359905251@nixpkgs.nixlore.dev>
In-Reply-To: <258858.rc1359079693@nixpkgs.nixlore.dev>
References: <258858@nixpkgs.nixlore.dev> <258858.rc1359079693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258858#discussion_r1359905251
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgtool/default.nix b/pkgs/development/python-modules/imgtool/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "imgtool";
> +  version = "1.10.0";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.9";

Done, but it won't build with python 3.8 because the cryptography module doesn't (even though it should), because of backports-zoneinfo which doesn't build. However, this is a cryptography module problem.
