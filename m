From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.hydra: 1.1.1 -> 1.2.0, python310Packages.omegaconf: 2.1.1 -> 2.2.2
Date: Wed, 20 Jul 2022 15:44:01 +0000
Message-ID: <181328.rc925767757@nixpkgs.nixlore.dev>
In-Reply-To: <181328@nixpkgs.nixlore.dev>
References: <181328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181328#discussion_r925767757
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/antlr4_9-python3-runtime/default.nix b/pkgs/development/python-modules/antlr4_9-python3-runtime/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildPythonPackage, isPy3k, python
> +, antlr4_9
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "antlr4_9-python3-runtime";
> +  inherit (antlr4_9.runtime.cpp) version src;
> +  disabled = !isPy3k;

Should probably be changed to `pythonOlder "3.5"` since it won't build without `typing` package otherwise (although surely no-one would notice this difference).
