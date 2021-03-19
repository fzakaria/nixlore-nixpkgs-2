From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow-bin_2: fix tensorflow-bin_2 on mac
Date: Fri, 19 Mar 2021 06:30:46 +0000
Message-ID: <116496.rc597435342@nixpkgs.nixlore.dev>
In-Reply-To: <116496.patch.1e48ad0403f2@nixpkgs.nixlore.dev>
References: <116496@nixpkgs.nixlore.dev> <116496.patch.1e48ad0403f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116496#discussion_r597435342
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-auth-oauthlib/default.nix b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
> @@ -28,6 +29,8 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  pytestFlagsArray = lib.optionals stdenv.isDarwin ["-k 'not test_run_local_server'"];

```suggestion
  disabledTests = lib.optionals stdenv.isDarwin [ "test_run_local_server" ];
```
