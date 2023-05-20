From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.core-big: fix CVE-2023-32700
Date: Sat, 20 May 2023 15:07:01 +0000
Message-ID: <233000.rc1199623402@nixpkgs.nixlore.dev>
In-Reply-To: <233000.patch.23cf0d4b69de@nixpkgs.nixlore.dev>
References: <233000@nixpkgs.nixlore.dev> <233000.patch.23cf0d4b69de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233000#discussion_r1199623402
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -202,6 +202,13 @@ core-big = stdenv.mkDerivation { #TODO: upmendex
>        url = "https://bugs.debian.org/cgi-bin/bugreport.cgi?att=1;bug=1009196;filename=reproducible_exception_strings.patch;msg=5";
>        sha256 = "sha256-RNZoEeTcWnrLaltcYrhNIORh42fFdwMzBfxMRWVurbk=";
>      })
> +    # fixes a security-issue in luatex that allows arbitrary code execution even with shell-escape disabled, see https://tug.org/~mseven/luatex.html
> +    (fetchpatch {
> +      url = "https://tug.org/~mseven/luatex-files/2022/patch";

```suggestion
      name = "CVE-2023-32700.patch";
      url = "https://tug.org/~mseven/luatex-files/2022/patch";
```
