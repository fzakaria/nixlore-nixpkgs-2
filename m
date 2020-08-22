From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pandas: fix for darwin
Date: Sat, 22 Aug 2020 18:29:02 +0000
Message-ID: <95992.rc475117629@nixpkgs.nixlore.dev>
In-Reply-To: <95992.patch.3ccc51290154@nixpkgs.nixlore.dev>
References: <95992@nixpkgs.nixlore.dev> <95992.patch.3ccc51290154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95992#discussion_r475117629
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -58,6 +58,8 @@ in buildPythonPackage rec {
>      xlwt
>    ];
>  
> +  hardeningDisable = optional isDarwin "strictoverflow";

```suggestion
  # doesn't work with -Werror,-Wunused-command-line-argument
  # https://github.com/NixOS/nixpkgs/issues/39687
  hardeningDisable = optional stdenv.cc.isClang "strictoverflow";
```
