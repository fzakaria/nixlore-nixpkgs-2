From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.sphinxcontrib-openapi: unbreak, switch to cilium fork
Date: Thu, 25 Aug 2022 19:18:05 +0000
Message-ID: <188280.rc955334938@nixpkgs.nixlore.dev>
In-Reply-To: <188280.rc955298052@nixpkgs.nixlore.dev>
References: <188280@nixpkgs.nixlore.dev> <188280.rc955298052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188280#discussion_r955334938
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

I initially packaged this with tests, and then saw the some tests are broken, on Python 3.10, while they succeed on 3.9.

See the [linked issue](https://github.com/ikalnytskyi/picobox/issues/55) for test logs.

I'm not sure if openapi or other potential downstream consumers of this package make use of the (currently broken) functionality that picobox exposes, and rather mark it as broken for 3.10.
