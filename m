From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Tue, 26 Oct 2021 14:38:16 +0000
Message-ID: <142301.rc736615151@nixpkgs.nixlore.dev>
In-Reply-To: <142301.patch.58dcf6d810ce@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev> <142301.patch.58dcf6d810ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#discussion_r736615151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reflink/default.nix b/pkgs/development/python-modules/reflink/default.nix
> @@ -15,10 +14,18 @@ buildPythonPackage rec {
> [...]
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "pytest-runner" ""
> +  '';
> +
> +
>    # FIXME: These do not work, and I have been unable to figure out why.
>    doCheck = false;

```suggestion
  '';

  # FIXME: These do not work, and I have been unable to figure out why.
  doCheck = false;
```
