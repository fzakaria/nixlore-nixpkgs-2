From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ng: disable broken "slow_write_pdf" tests
Date: Sun, 20 Feb 2022 10:26:46 +0000
Message-ID: <158118.rc810603045@nixpkgs.nixlore.dev>
In-Reply-To: <158118.patch.95f3334e3ebc@nixpkgs.nixlore.dev>
References: <158118@nixpkgs.nixlore.dev> <158118.patch.95f3334e3ebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158118#discussion_r810603045
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ng/default.nix b/pkgs/applications/office/paperless-ng/default.nix
> @@ -54,6 +55,15 @@ py.pkgs.pythonPackages.buildPythonApplication rec {
>      sha256 = "oVSq0AWksuWC81MF5xiZ6ZbdKKtqqphmL+xIzJLaDMw=";
>    };
>  
> +  patches = [
> +    # Fix the `slow_write_pdf` test:
> +    # https://github.com/NixOS/nixpkgs/issues/136626
> +    (fetchpatch {
> +      url = "https://github.com/paperless-ngx/paperless-ngx/pull/66/commits/4fbabe43ea12811864e9676b04d82a82b38e799d.patch";

```suggestion
      url = "https://github.com/paperless-ngx/paperless-ngx/commit/4fbabe43ea12811864e9676b04d82a82b38e799d.patch";
```
