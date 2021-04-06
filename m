From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gdown: fix build
Date: Tue, 06 Apr 2021 00:32:43 +0000
Message-ID: <118635.rc607411012@nixpkgs.nixlore.dev>
In-Reply-To: <118635.patch.7e4a51394e04@nixpkgs.nixlore.dev>
References: <118635@nixpkgs.nixlore.dev> <118635.patch.7e4a51394e04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118635#discussion_r607411012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gdown/default.nix b/pkgs/development/python-modules/gdown/default.nix
> @@ -16,7 +16,12 @@ buildPythonApplication rec {
>      sha256 = "4b3a1301e57bfd8dce939bf25ef8fbb4b23967fd0f878eede328bdcc41386bac";
>    };
>  
> -  propagatedBuildInputs = [ filelock requests tqdm setuptools ];
> +  propagatedBuildInputs = [
> +    filelock
> +    requests
> +    six

```suggestion
    requests
    setuptools
    six
```
```
results/gdown/bin/gdown --version
Traceback (most recent call last):
  File "/nix/store/x8m83myhw1nsa5i7kj3h64xn4ds4l8z7-gdown-3.12.2/bin/.gdown-wrapped", line 6, in <module>
    from gdown.cli import main
  File "/nix/store/x8m83myhw1nsa5i7kj3h64xn4ds4l8z7-gdown-3.12.2/lib/python3.8/site-packages/gdown/__init__.py", line 3, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
