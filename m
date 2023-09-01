From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.auditok: init at 0.1.5
Date: Fri, 01 Sep 2023 07:27:51 +0000
Message-ID: <252715.rc1312672574@nixpkgs.nixlore.dev>
In-Reply-To: <252715@nixpkgs.nixlore.dev>
References: <252715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252715#discussion_r1312672574
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/auditok_0_1_5/default.nix b/pkgs/development/python-modules/auditok_0_1_5/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, unittestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "auditok";
> +  # The most recent version is 0.2.0, but the only dependent package is
> +  # ffsubsync, which is pinned at 0.1.5.
> +  version = "0.1.5";

Limiting new module to supported Python releases avoid dealing with legacy Python version. Also, the chance is high that nobody will use it on Python 3.1.

```suggestion
  version = "0.1.5";
  format = "setuptools";

  disabled = pythonOlder "3.7";
```
