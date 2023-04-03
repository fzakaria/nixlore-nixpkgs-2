From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pyarrow: fix build
Date: Mon, 03 Apr 2023 11:32:49 +0000
Message-ID: <224466.rc1155838979@nixpkgs.nixlore.dev>
In-Reply-To: <224466.rc1155832408@nixpkgs.nixlore.dev>
References: <224466@nixpkgs.nixlore.dev> <224466.rc1155832408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224466#discussion_r1155838979
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -84,6 +84,9 @@ buildPythonPackage rec {
>  
>    __darwinAllowLocalNetworking = true;
>  
> +  # fix on current master
> +  patches = [ ./fix_test_generic_options.patch ];

the problem is that sourceRoot is changed for this repo. so the patch might not be able to apply. I had to edit the patch to get from starting from pyarrow instead of python/pyarrow.
