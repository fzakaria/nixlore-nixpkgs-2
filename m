From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Samuela/jupyter stuff
Date: Wed, 04 May 2022 19:58:52 +0000
Message-ID: <171563.rc865283159@nixpkgs.nixlore.dev>
In-Reply-To: <171563.patch.e64b37de8c23@nixpkgs.nixlore.dev>
References: <171563@nixpkgs.nixlore.dev> <171563.patch.e64b37de8c23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171563#discussion_r865283159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
> @@ -41,46 +44,55 @@ buildPythonPackage rec {
> [...]
>  
> -  checkInputs = [ pytestCheckHook glibcLocales ];
> -
>    propagatedBuildInputs = [
> -    entrypoints bleach mistune jinja2 pygments traitlets testpath
> -    jupyter_core nbformat ipykernel pandocfilters tornado jupyter-client
> -    defusedxml beautifulsoup4
>      (nbclient.override { doCheck = false; }) # avoid infinite recursion

Please move that into top-level to make sure we don't mix two versions.
