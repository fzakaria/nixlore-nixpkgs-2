From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpuset: 1.5.8 -> 1.6
Date: Thu, 24 Dec 2020 03:07:26 +0000
Message-ID: <107512.rc548361992@nixpkgs.nixlore.dev>
In-Reply-To: <107512.patch.563ce8741238@nixpkgs.nixlore.dev>
References: <107512@nixpkgs.nixlore.dev> <107512.patch.563ce8741238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107512#discussion_r548361992
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpuset/default.nix b/pkgs/os-specific/linux/cpuset/default.nix
> @@ -1,27 +1,37 @@
> [...]
> +pythonPackages.buildPythonApplication rec {
>    pname = "cpuset";
> -  version = "1.5.8";
> +  version = "1.6";
>  
> -  propagatedBuildInputs = [ ];
> +  propagatedBuildInputs = with pythonPackages; [
> +    configparser

Not necessary for Python 3, but if we want this package to continue to work with Python 2 this needs to be included.
