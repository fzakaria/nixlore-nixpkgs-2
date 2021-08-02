From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autosuspend: init at 3.1.3
Date: Mon, 02 Aug 2021 14:22:52 +0000
Message-ID: <132407.rc681014600@nixpkgs.nixlore.dev>
In-Reply-To: <132407.patch.05d2e7954597@nixpkgs.nixlore.dev>
References: <132407@nixpkgs.nixlore.dev> <132407.patch.05d2e7954597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132407#discussion_r681014600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/autosuspend/default.nix b/pkgs/tools/misc/autosuspend/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    };
> +  };
> +  sphinx-issues = with python3.pkgs; buildPythonPackage rec {
> +    pname = "sphinx-issues";
> +    version = "1.2.0";
> +    disabled = pythonOlder "3.6";
> +
> +    buildInputs = [ setuptools-scm setuptools ];

```suggestion
    nativeBuildInputs = [ setuptools-scm ];
    buildInputs = [ setuptools ];
```
