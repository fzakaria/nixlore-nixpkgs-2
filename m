From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Thu, 03 Aug 2023 01:06:08 +0000
Message-ID: <245670.rc1282540402@nixpkgs.nixlore.dev>
In-Reply-To: <245670.rc1282023854@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.rc1282023854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1282540402
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbqa/default.nix b/pkgs/development/python-modules/nbqa/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +, pyupgrade
> +, ruff
> +, tokenize-rt
> +, tomli
> +}:
> +buildPythonPackage rec {
> +  pname = "nbqa";
> +  version = "1.7.0";

There's even more packages which use the default:

```console
$ rg --files-without-match 'format = ' pkgs/development/python-modules/*/default.nix | wc -l
2759
```

But if there's some official documentation recommending specifying this value I'd be happy to change.
