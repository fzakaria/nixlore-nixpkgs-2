From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yamllint: 1.25.0 -> 1.26.0
Date: Fri, 02 Apr 2021 13:04:46 +0000
Message-ID: <118304.rc606227867@nixpkgs.nixlore.dev>
In-Reply-To: <118304.rc606169544@nixpkgs.nixlore.dev>
References: <118304@nixpkgs.nixlore.dev> <118304.rc606169544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118304#discussion_r606227867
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
> +    "test_key_ordering"

@Mic92 This is an [upstream issue](https://github.com/adrienverge/yamllint/issues/307) having to do with locale on BSDs (Darwin).

I've modified my commit to wrap these in a lib.optional stdenv.isDarwin clause.

@dotlambda I've reproduced failure with test_find_files_recursively and added it back in. There seems to already be an upstream issue [here](https://github.com/adrienverge/yamllint/issues/334).
