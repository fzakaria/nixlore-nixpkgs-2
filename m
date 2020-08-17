From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Duplicity fix b2 backend
Date: Mon, 17 Aug 2020 20:57:31 +0000
Message-ID: <95714.rc471770978@nixpkgs.nixlore.dev>
In-Reply-To: <95714.patch.1a22ed49e5e6@nixpkgs.nixlore.dev>
References: <95714@nixpkgs.nixlore.dev> <95714.patch.1a22ed49e5e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95714#discussion_r471770978
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/b2sdk/default.nix b/pkgs/development/python-modules/b2sdk/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildPythonPackage, fetchPypi, setuptools_scm
> +, requests, arrow, logfury, tqdm }:
> +
> +buildPythonPackage rec {
> +  pname = "b2sdk";
> +  version = "1.1.4";

```suggestion
  version = "1.1.4";
  disabled = isPy27;
```
really old version of arrow
```
  ERROR: Could not find a version that satisfies the requirement arrow<0.13.1,>=0.8.0; python_version <= "3.4" (from b2sdk==1.1.4) (from versions: none)
  ERROR: No matching distribution found for arrow<0.13.1,>=0.8.0; python_version <= "3.4" (from b2sdk==1.1.4)
```
