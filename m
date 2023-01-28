From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hledger-utils: init at 1.12.1 (also init so far unpackaged dependencies)
Date: Sat, 28 Jan 2023 21:03:27 +0000
Message-ID: <212407.rc1089812055@nixpkgs.nixlore.dev>
In-Reply-To: <212407.patch.332a06e011fe@nixpkgs.nixlore.dev>
References: <212407@nixpkgs.nixlore.dev> <212407.patch.332a06e011fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212407#discussion_r1089812055
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drawille/default.nix b/pkgs/development/python-modules/drawille/default.nix
> @@ -0,0 +1,19 @@
> +{lib, buildPythonPackage, fetchPypi}:
> +
> +buildPythonPackage rec {
> +  pname = "drawille";
> +  version = "0.1.0";

```suggestion
  version = "0.1.0";
  format = "setuptools";
```

Set an explicit format, `setuptools` for `setup.py` based builds. Same for the other packages.
