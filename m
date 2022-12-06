From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.google-auth-oauthlib: fix build on darwin
Date: Tue, 06 Dec 2022 00:32:43 +0000
Message-ID: <204589.rc1040260790@nixpkgs.nixlore.dev>
In-Reply-To: <204589.patch.ba6a0cb3ba91@nixpkgs.nixlore.dev>
References: <204589@nixpkgs.nixlore.dev> <204589.patch.ba6a0cb3ba91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204589#discussion_r1040260790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-auth-oauthlib/default.nix b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
> @@ -34,7 +34,9 @@ buildPythonPackage rec {
>    ];
>  
>    disabledTests = lib.optionals stdenv.isDarwin [
> +    # requires loopback networking
>      "test_run_local_server"
> +    "test_get_user_credentials"
>    ];

```suggestion
  # some tests require loopback networking
  __darwinAllowLocalNetworking = true;
```
