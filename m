From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yamllint: 1.25.0 -> 1.26.0
Date: Fri, 02 Apr 2021 12:59:45 +0000
Message-ID: <118304.rc606226056@nixpkgs.nixlore.dev>
In-Reply-To: <118304.rc606175063@nixpkgs.nixlore.dev>
References: <118304@nixpkgs.nixlore.dev> <118304.rc606175063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118304#discussion_r606226056
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamllint/default.nix b/pkgs/development/python-modules/yamllint/default.nix
> @@ -27,8 +27,8 @@ buildPythonPackage rec {
>    ];
>  
>    disabledTests = [
> -    # Test failure could be related to https://github.com/adrienverge/yamllint/issues/334
> -    "test_find_files_recursively"
> +    "test_cli"

My apologies, the failing tests only fail on BSDs (Darwin). See [upstream issue](https://github.com/adrienverge/yamllint/issues/307).

I've modified my commit to wrap these in a `lib.optional stdenv.isDarwin` clause.

@dotlambda I've reproduced failure with `test_find_files_recursively` and added it back in. There seems to already be an upstream issue [here](https://github.com/adrienverge/yamllint/issues/334).
