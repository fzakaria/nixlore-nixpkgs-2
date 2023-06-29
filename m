From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Thu, 29 Jun 2023 08:42:49 +0000
Message-ID: <239969.rc1246318495@nixpkgs.nixlore.dev>
In-Reply-To: <239969.rc1244719985@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.rc1244719985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1246318495
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -17,46 +22,156 @@
> [...]
> +  datasets = [
> +    "ascent"
> +    "ecg"
> +    "face"
> +  ];
> +  curl = "${lib.getBin buildPackages.curl}/bin/curl";
> +  # Make sure numpy uses the same blas package
> +  numpy' = numpy.override {

> Is there a reason to pass a different blas to scipy than to numpy? I saw [#230131 (comment)](https://github.com/NixOS/nixpkgs/pull/230131#discussion_r1189673806) but I think we can override blas on package set level as well.

@FRidh I tried the following addition to `all-packages.nix`:

```nix
  python3MyBlas = python3.override {
    packageOverrides = self: super: {
      blas = super.pkgs.blas.override {
        blasProvider = super.pkgs.mkl;
      };
    };
  };
```

And I got the error:

```
       error: blas should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.
```

It does evaluate if I indeed use `toPythonModule`. Do you think it makes sense to do that? If so, perhaps this should be documented in `language-frameworks/python.section.md`...
