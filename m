From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake8-polyfill: fix build
Date: Thu, 25 Nov 2021 08:30:33 +0000
Message-ID: <147332.rc756667472@nixpkgs.nixlore.dev>
In-Reply-To: <147332.patch.3fee224dcc9c@nixpkgs.nixlore.dev>
References: <147332@nixpkgs.nixlore.dev> <147332.patch.3fee224dcc9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147332#discussion_r756667472
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flake8-polyfill/default.nix b/pkgs/development/python-modules/flake8-polyfill/default.nix
> @@ -11,6 +11,16 @@ buildPythonPackage rec {
>      sha256 = "1nlf1mkqw856vi6782qcglqhaacb23khk9wkcgn55npnjxshhjz4";
>    };
>  
> +  patches = [
> +    # Notified upstream. Check if this is merged before the next release.
> +    # TODO: Update this patch when there is a version upgrade to flake8.
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/PyCQA/flake8-polyfill/pull/14.patch";

technically not a stable url, so contents are free to change
```suggestion
      url = "https://github.com/PyCQA/flake8-polyfill/pull/14/commits/c531c24302f1414904b7e0af352e1ee7b91f1e09.patch";
```
