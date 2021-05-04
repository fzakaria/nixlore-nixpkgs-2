From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.markdown-it-py: 0.6.2 -> 1.0.0; python3Packages.jupytext: 1.11.0 -> 1.11.2
Date: Tue, 04 May 2021 06:30:00 +0000
Message-ID: <121648.rc625535856@nixpkgs.nixlore.dev>
In-Reply-To: <121648.patch.8b94f8604422@nixpkgs.nixlore.dev>
References: <121648@nixpkgs.nixlore.dev> <121648.patch.8b94f8604422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121648#discussion_r625535856
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linkify-it-py/default.nix b/pkgs/development/python-modules/linkify-it-py/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, coverage
> +, pytest-cov
> +, uc-micro-py
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "linkify-it-py";
> +  version = "1.0.1";

Only [Python > 3.6](https://github.com/tsutsu3/linkify-it-py/blob/main/setup.py#L37) is  supported.

```suggestion
  version = "1.0.1";
  disabled = pythonOlder "3.6";
```
