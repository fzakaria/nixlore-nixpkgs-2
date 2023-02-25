From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-doc: remove Python overrides
Date: Sat, 25 Feb 2023 20:19:10 +0000
Message-ID: <218315.rc1117972198@nixpkgs.nixlore.dev>
In-Reply-To: <218315.patch.83123c1d04ea@nixpkgs.nixlore.dev>
References: <218315@nixpkgs.nixlore.dev> <218315.patch.83123c1d04ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218315#discussion_r1117972198
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/htmldocs.nix b/pkgs/os-specific/linux/kernel/htmldocs.nix
> @@ -10,35 +10,6 @@
>  , which
>  }:
>  
> -let
> -  py = python3.override {
> -    packageOverrides = final: prev: rec {
> -      docutils_old = prev.docutils.overridePythonAttrs (oldAttrs: rec {

This should have been
```suggestion
      docutils = prev.docutils.overridePythonAttrs (oldAttrs: rec {
```
to prevent the error.
