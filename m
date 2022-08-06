From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] streamlink: 3.2.0 -> 5.0.1; pythonPackages.versioningit: init at 2.0.1
Date: Sat, 06 Aug 2022 03:04:15 +0000
Message-ID: <180910.rc939472542@nixpkgs.nixlore.dev>
In-Reply-To: <180910.patch.453efa3153cc@nixpkgs.nixlore.dev>
References: <180910@nixpkgs.nixlore.dev> <180910.patch.453efa3153cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180910#discussion_r939472542
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/versioningit/default.nix b/pkgs/development/python-modules/versioningit/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-wWkTrzW76WeXuqOgkQ/GCxwF0lrFkd72Ij+oBvmcvlg=";
> +  };
> +
> +  format = "pyproject";

```suggestion
  disabled = pythonOlder "3.8";
  format = "pyproject";

  src = fetchPypi {
    inherit pname version;
    sha256 = "sha256-wWkTrzW76WeXuqOgkQ/GCxwF0lrFkd72Ij+oBvmcvlg=";
  };

```
most common to push all of the "high level" configuration toward the top
