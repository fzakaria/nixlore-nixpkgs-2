From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add fastai
Date: Mon, 13 Feb 2023 21:08:50 +0000
Message-ID: <215614.rc1105018910@nixpkgs.nixlore.dev>
In-Reply-To: <215614.rc1103667581@nixpkgs.nixlore.dev>
References: <215614@nixpkgs.nixlore.dev> <215614.rc1103667581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215614#discussion_r1105018910
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/execnb/default.nix b/pkgs/development/python-modules/execnb/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, ipython
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "execnb";
> +  version = "0.1.4";
> +  disabled = pythonOlder "3.6";

So `pyproject.toml` is preferred as it's more static and Python packaging is moving towards it where possible.  I suppose the `nixpkgs` maintainers prefer this to be made explicit to aid in moving towards pyproject-based builds where possible?
