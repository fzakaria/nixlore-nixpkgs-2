From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.typing-extensions: 3.10.0.2 -> 4.0.1, python3Packages.importlib-metadata: 4.8.2 -> 4.10.0
Date: Thu, 30 Dec 2021 17:31:08 +0000
Message-ID: <152660.rc776813628@nixpkgs.nixlore.dev>
In-Reply-To: <152660.patch.580d3db631fe@nixpkgs.nixlore.dev>
References: <152660@nixpkgs.nixlore.dev> <152660.patch.580d3db631fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152660#discussion_r776813628
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typing-extensions/default.nix b/pkgs/development/python-modules/typing-extensions/default.nix
> @@ -1,27 +1,53 @@
> [...]
>  
> -in buildPythonPackage rec {
> -  pname = "typing_extensions";
> -  version = "3.10.0.2";
> +buildPythonPackage rec {
> +  pname = "typing-extensions";
> +  version = "4.0.1";
> +  format = "pyproject";

I'm assuming this is the cause of

```
$ nix-env --option system x86_64-linux -f /home/jon/.cache/nixpkgs-review/pr-152660-1/nixpkgs -qaP --xml --out-path --show-trace --meta
error: stack overflow (possible infinite recursion)
```
