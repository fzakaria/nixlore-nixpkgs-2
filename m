From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pydeck: fix build
Date: Mon, 09 May 2022 18:12:06 +0000
Message-ID: <172055.rc868287031@nixpkgs.nixlore.dev>
In-Reply-To: <172055.patch.6df1ed59344f@nixpkgs.nixlore.dev>
References: <172055@nixpkgs.nixlore.dev> <172055.patch.6df1ed59344f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172055#discussion_r868287031
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydeck/default.nix b/pkgs/development/python-modules/pydeck/default.nix
> @@ -1,11 +1,32 @@
> [...]
>    pname = "pydeck";
>    version = "0.7.1";
> +  format = "pyproject";
>  
>    disabled = pythonOlder "3.7";
>  
> +  patches = [
> +    (fetchpatch {

do you mind adding a comment for others?
```suggestion
    # fixes build with latest setuptools
    (fetchpatch {
```
