From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.omegaconf: Enable more tests
Date: Wed, 03 Aug 2022 22:33:16 +0000
Message-ID: <182823.rc937190368@nixpkgs.nixlore.dev>
In-Reply-To: <182823.patch.f7c5adbd3eaf@nixpkgs.nixlore.dev>
References: <182823@nixpkgs.nixlore.dev> <182823.patch.f7c5adbd3eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182823#discussion_r937190368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydevd/default.nix b/pkgs/development/python-modules/pydevd/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pydevd";
> +  version = "2.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "fabioz";
> +    repo = "PyDev.Debugger";
> +    rev = "pydev_debugger_2_8_0";

```suggestion
    rev = "pydev_debugger_${lib.replaceStrings ["."] ["_"] version}";
```
