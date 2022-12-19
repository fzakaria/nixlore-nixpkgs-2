From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 1.9.2 -> 1.10.2
Date: Mon, 19 Dec 2022 12:38:13 +0000
Message-ID: <206835.rc1052155797@nixpkgs.nixlore.dev>
In-Reply-To: <206835.patch.79bd738255a6@nixpkgs.nixlore.dev>
References: <206835@nixpkgs.nixlore.dev> <206835.patch.79bd738255a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206835#discussion_r1052155797
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -246,8 +227,18 @@ python.pkgs.pythonPackages.buildPythonApplication rec {
> [...]
> +    substituteInPlace src/paperless_tesseract/tests/test_parser.py \
> +      --replace "this is awebp document" "this is a webp document"
>    '';
>  
> +  disabledTests = [
> +    # FileNotFoundError(2, 'No such file or directory'): /build/tmp...
> +    "test_script_with_output"
> +    # AssertionError: 10 != 4 (timezone/time issue)

```suggestion
    # AssertionError: 10 != 4 (timezone/time issue)
    # Due to getting local time from modification date in test_consumer.py
```
