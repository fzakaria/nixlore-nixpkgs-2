From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlwatch: add dependencies
Date: Fri, 21 Jul 2023 15:21:05 +0000
Message-ID: <234318.rc1270802110@nixpkgs.nixlore.dev>
In-Reply-To: <234318.rc1263026398@nixpkgs.nixlore.dev>
References: <234318@nixpkgs.nixlore.dev> <234318.rc1263026398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234318#discussion_r1270802110
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/urlwatch/default.nix b/pkgs/tools/networking/urlwatch/default.nix
> @@ -1,6 +1,18 @@
> [...]
> +, withColoredStdoutReporter ? false
> +, withXMPPReporter ? false
> +
> +, withOCRFilter ? false
> +, withPdf2textFilter ? false
> +, withHtml2textFilter ? false
> +, withBeautifyFilter ? false
> +, withJqFilter ? false

I think html2text and jq cover most of use cases.

So it's worth making two packages urlwatch and urlwatch-full, like this

``` nix
  urlwatch = callPackage ../tools/networking/urlwatch {
  	withHtml2textFilter = true;
  	withJqFilter = true;
  };

  urlwatch-full = callPackage ../tools/networking/urlwatch {
    withPushbulletReporter = true;
    withMatrixReporter = true;
    withColoredStdoutReporter = true;
    withXMPPReporter = true;

    withOCRFilter = true;
    withPdf2textFilter = true;
    withHtml2textFilter = true;
    withBeautifyFilter = true;
    withJqFilter = true;
  };

```
