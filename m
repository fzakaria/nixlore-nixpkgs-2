From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-lsp-server: add missing setuptools
Date: Tue, 08 Nov 2022 20:46:43 +0000
Message-ID: <200259.rc1017097072@nixpkgs.nixlore.dev>
In-Reply-To: <200259.patch.7f651a9c447c@nixpkgs.nixlore.dev>
References: <200259@nixpkgs.nixlore.dev> <200259.patch.7f651a9c447c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200259#discussion_r1017097072
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lsp-server/default.nix b/pkgs/development/python-modules/python-lsp-server/default.nix
> @@ -142,6 +142,7 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [
>      "pylsp"
> +    "pylsp.python_lsp"

This is what __main__ imports but it doesn't reproduce the error, probably nativeBuildInputs is still available during check phase
