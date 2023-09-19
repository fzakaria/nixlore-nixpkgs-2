From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] python3Packages.flitBuildHook: remove
Date: Tue, 19 Sep 2023 13:12:58 +0000
Message-ID: <254309.rc1330104944@nixpkgs.nixlore.dev>
In-Reply-To: <254309.patch.4fcabcd8371c@nixpkgs.nixlore.dev>
References: <254309@nixpkgs.nixlore.dev> <254309.patch.4fcabcd8371c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254309#discussion_r1330104944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zeversolarlocal/default.nix b/pkgs/development/python-modules/zeversolarlocal/default.nix
> @@ -21,6 +22,19 @@ buildPythonPackage rec {
> [...]
> +  # patch below won't apply due to different line endings
> +  prePatch = ''
> +    sed -e "s/\r//g" -i pyproject.toml
> +  '';
> +
> +  patches = [
> +    # Raise the flit-core limit
> +    (fetchpatch { # https://github.com/sander76/zeversolarlocal/pull/4

```suggestion
    # https://github.com/sander76/zeversolarlocal/pull/4
    (fetchpatch {
```
