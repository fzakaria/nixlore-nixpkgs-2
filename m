From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nbclassic: fix build failure due to nodejs deps
Date: Mon, 15 Aug 2022 16:23:45 +0000
Message-ID: <186703.rc945921639@nixpkgs.nixlore.dev>
In-Reply-To: <186703.rc945565449@nixpkgs.nixlore.dev>
References: <186703@nixpkgs.nixlore.dev> <186703.rc945565449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186703#discussion_r945921639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notebook_shim/default.nix b/pkgs/development/python-modules/notebook_shim/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +}:
> +buildPythonPackage rec {
> +  pname = "notebook_shim";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jupyter";
> +    repo = pname;

Re-using pname all over the place does not make code easier to read and I am trying to convince people to avoid it.

> Or are you suggesting that pname should be notebook-shim? 

That, too and then it wouldn't match anyway.
