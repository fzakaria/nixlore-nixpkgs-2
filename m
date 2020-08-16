From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.librosa: fix required package pooch
Date: Sun, 16 Aug 2020 22:54:02 +0000
Message-ID: <95605.rc471169122@nixpkgs.nixlore.dev>
In-Reply-To: <95605.patch.84e8bf89fa02@nixpkgs.nixlore.dev>
References: <95605@nixpkgs.nixlore.dev> <95605.patch.84e8bf89fa02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95605#discussion_r471169122
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pooch/default.nix b/pkgs/development/python-modules/pooch/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, packaging
> +, appdirs
> +, requests
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pooch";
> +  version = "1.0.0";

```suggestion
  version = "1.0.0";
  disabled = isPy27;
```

```
  Processing ./pooch-1.0.0-py2-none-any.whl
  ERROR: Package 'pooch' requires a different Python: 2.7.18 not in '>=3.5'
```
