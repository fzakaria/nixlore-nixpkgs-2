From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] auditwheel: init at 4.0.0
Date: Wed, 12 May 2021 11:04:39 +0000
Message-ID: <122607.rc630941579@nixpkgs.nixlore.dev>
In-Reply-To: <122607.patch.40f4afaf3fdd@nixpkgs.nixlore.dev>
References: <122607@nixpkgs.nixlore.dev> <122607.patch.40f4afaf3fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122607#discussion_r630941579
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/auditwheel/default.nix b/pkgs/development/python-modules/auditwheel/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, pythonAtLeast
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "auditwheel";
> +  version = "4.0.0";
> +
> +  disabled = ! pythonAtLeast "3.6";

```suggestion
  disabled = pythonOlder "3.6";
```
