From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyxdg: fix call to missing class field Type
Date: Sat, 06 Jun 2020 19:24:45 +0000
Message-ID: <89570.rc436294104@nixpkgs.nixlore.dev>
In-Reply-To: <89570.patch.1968f115b5b5@nixpkgs.nixlore.dev>
References: <89570@nixpkgs.nixlore.dev> <89570.patch.1968f115b5b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89570#discussion_r436294104
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxdg/default.nix b/pkgs/development/python-modules/pyxdg/default.nix
> @@ -15,6 +16,14 @@ buildPythonPackage rec {
>    # error: invalid command 'test'
>    doCheck = false;
>  
> +  patches = [ 
> +    # see: https://gitlab.freedesktop.org/xdg/pyxdg/-/merge_requests/5 
> +    (fetchpatch {
> +      url = " https://gitlab.freedesktop.org/xdg/pyxdg/-/commit/78405aaa34463db2c6f33ca28ae2293dd3bb1e91.patch";

```suggestion
      url = "https://gitlab.freedesktop.org/xdg/pyxdg/-/commit/78405aaa34463db2c6f33ca28ae2293dd3bb1e91.patch";
```
There's a spurious space. (It doesn't affect the functionality afaict.)
