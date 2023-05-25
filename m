From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbcsr: init at 2.5.0
Date: Thu, 25 May 2023 11:28:26 +0000
Message-ID: <233842.rc1205377397@nixpkgs.nixlore.dev>
In-Reply-To: <233842.patch.4f2313dd9064@nixpkgs.nixlore.dev>
References: <233842@nixpkgs.nixlore.dev> <233842.patch.4f2313dd9064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233842#discussion_r1205377397
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22946,6 +22946,12 @@ with pkgs;
>  
>    toml-f = callPackage ../development/libraries/toml-f { };
>  
> +  fypp = callPackage ../development/python-modules/fypp {

Just grepping around for `buildPythonApplication` it yields two patterns that are commonly used:
```suggestion
  fypp =python3Packages.callPackage  ../development/python-modules/fypp {
```
and using `python3Packages` as input (i.e. using then `python3Packages.buildPythonApplication` directly).
