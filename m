From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.grad-cam: init at 1.4.6
Date: Wed, 08 Feb 2023 00:09:49 +0000
Message-ID: <215197.rc1099452123@nixpkgs.nixlore.dev>
In-Reply-To: <215197.patch.14edf27b25d9@nixpkgs.nixlore.dev>
References: <215197@nixpkgs.nixlore.dev> <215197.patch.14edf27b25d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215197#discussion_r1099452123
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grad-cam/default.nix b/pkgs/development/python-modules/grad-cam/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +, tqdm
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "grad-cam";
> +  version = "1.4.6";
> +  disabled = pythonOlder "3.6";
> +  format = "setuptools";

Let's use pyproject here instead. It has a better idea about the separation between build and runtime dependencies.

Might need to add `setuptools` into `nativeBuildInputs` then.
