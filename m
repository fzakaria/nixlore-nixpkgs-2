From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antlr4_13: init at 4.13.0 and set as default
Date: Sun, 03 Sep 2023 13:05:19 +0000
Message-ID: <238543.rc1314252138@nixpkgs.nixlore.dev>
In-Reply-To: <238543.rc1308392286@nixpkgs.nixlore.dev>
References: <238543@nixpkgs.nixlore.dev> <238543.rc1308392286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238543#discussion_r1314252138
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/antlr4-python3-runtime/default.nix b/pkgs/development/python-modules/antlr4-python3-runtime/default.nix
> @@ -1,16 +1,24 @@
> [...]
>  
>    sourceRoot = "source/runtime/Python3";
>  
> +  nativeBuildInputs = [
> +    setuptools
> +  ];
> +
>    # in 4.9, test was renamed to tests

> I think the comment pretty much has explained it, so the folder is named `test` pre 4.9, but `tests` since 4.9.

@NickCao what I tried to propose, is that perhaps because this expression is used with only a single `antlr4.runtime.cpp.src`, the asterisk could be removed.
