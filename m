From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pyarrow: fix build
Date: Mon, 03 Apr 2023 11:25:57 +0000
Message-ID: <224466.rc1155832408@nixpkgs.nixlore.dev>
In-Reply-To: <224466.patch.cebe5de8aff7@nixpkgs.nixlore.dev>
References: <224466@nixpkgs.nixlore.dev> <224466.patch.cebe5de8aff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224466#discussion_r1155832408
X-GitHub-Login: wegank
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

Could we fetchpatch from https://github.com/apache/arrow/commit/bce43175aa8cfb4534d3efbcc092f697f25f0f5a?
