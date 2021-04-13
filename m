From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.weasyprint: fix failing build
Date: Tue, 13 Apr 2021 02:09:20 +0000
Message-ID: <119270.rc612078203@nixpkgs.nixlore.dev>
In-Reply-To: <119270.patch.902bef491bf3@nixpkgs.nixlore.dev>
References: <119270@nixpkgs.nixlore.dev> <119270.patch.902bef491bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119270#discussion_r612078203
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -45,7 +45,10 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ cairosvg pyphen cffi cssselect lxml html5lib tinycss pygobject2 ];
>  
> +  # pango.patch can be removed after next release of weasyprint, see:
> +  # https://github.com/Kozea/WeasyPrint/issues/1333#issuecomment-818062970
>    patches = [
> +    ./pango.patch

Can we use `fetchpatch` here instead?

```suggestion
    (fetchpatch {
      # https://github.com/Kozea/WeasyPrint/issues/1333#issuecomment-818062970
      url = "https://github.com/Kozea/WeasyPrint/commit/47043a1fd7e50a892b9836466f521df85d597c44.patch";
      sha256 = "0000000000000000000000000000000000000000000000000000000000000000";
    })
```
