From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.w3lib: disable regressed test
Date: Fri, 16 Jun 2023 06:20:17 +0000
Message-ID: <238004.rc1231823685@nixpkgs.nixlore.dev>
In-Reply-To: <238004.patch.9bd307cf97b0@nixpkgs.nixlore.dev>
References: <238004@nixpkgs.nixlore.dev> <238004.patch.9bd307cf97b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238004#discussion_r1231823685
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/w3lib/default.nix b/pkgs/development/python-modules/w3lib/default.nix
> @@ -25,8 +26,10 @@ buildPythonPackage rec {
>      "w3lib"
>    ];
>  
> -  disabledTests = [
> -    "test_add_or_replace_parameter"
> +  disabledTests = lib.optional (pythonAtLeast "3.11") [

This should be `lib.optionals` since the second argument is a list
```suggestion
  disabledTests = lib.optionals (pythonAtLeast "3.11") [
```
Besides that. LGTM
