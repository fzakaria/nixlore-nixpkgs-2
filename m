From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptools-scm: 6.0.1 -> 6.3.1, enable tests
Date: Sat, 04 Sep 2021 17:16:47 +0000
Message-ID: <136644.rc702307714@nixpkgs.nixlore.dev>
In-Reply-To: <136644.patch.8fa32dafcc31@nixpkgs.nixlore.dev>
References: <136644@nixpkgs.nixlore.dev> <136644.patch.8fa32dafcc31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136644#discussion_r702307714
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-scm/tests.nix b/pkgs/development/python-modules/setuptools-scm/tests.nix
> @@ -0,0 +1,33 @@
> [...]
> +, pytestCheckHook
> +, git
> +, mercurial
> +, pip
> +, virtualenv
> +}:
> +
> +buildPythonPackage rec {

Would it not be better to do a `.overrideAttrs` here? If someone adds any e.g. patches or other quirks to the parent package, that won't get reflected in the test run.
