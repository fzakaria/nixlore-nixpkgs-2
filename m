From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.sphinxcontrib-openapi: unbreak, switch to cilium fork
Date: Fri, 26 Aug 2022 11:06:56 +0000
Message-ID: <188280.rc955931377@nixpkgs.nixlore.dev>
In-Reply-To: <188280.rc955298052@nixpkgs.nixlore.dev>
References: <188280@nixpkgs.nixlore.dev> <188280.rc955298052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188280#discussion_r955931377
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/picobox/default.nix b/pkgs/development/python-modules/picobox/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "picobox";
> +  version = "2.2.0";
> +
> +  # currently broken on 3.10 due to https://github.com/ikalnytskyi/picobox/issues/55
> +  disabled = isPy27 || pythonAtLeast "3.10";

As written further down, tests for python 3.10 are fixed by `fetchpatch`'ing another commit (not yet released). This is now not marked as broken for 3.10 anymore.
