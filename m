From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.9.4 -> 1.9.6
Date: Thu, 02 Jul 2020 15:19:39 +0000
Message-ID: <92001.rc449077861@nixpkgs.nixlore.dev>
In-Reply-To: <92001.patch.9c81792dbe31@nixpkgs.nixlore.dev>
References: <92001@nixpkgs.nixlore.dev> <92001.patch.9c81792dbe31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92001#discussion_r449077861
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vulnix/default.nix b/pkgs/tools/security/vulnix/default.nix
> @@ -19,6 +24,9 @@ python3Packages.buildPythonApplication rec {
>      pytest-flake8
>    ];
>  
> +  # indirect dependency ZConfig (from ZODB) does not support Python 3.8
> +  disabled = python.passthru.pythonAtLeast "3.8";

Actually, you could use:

```python
disabled = python3Packages.python.passthru.pythonAtLeast "3.8";
```

this will avoid adding a dependency and ensure that `python` and `python3Packages.python` refer to the same python
