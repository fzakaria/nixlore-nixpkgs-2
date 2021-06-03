From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.python-redis-lock: fix build on darwin
Date: Thu, 03 Jun 2021 10:35:46 +0000
Message-ID: <125460.rc644682146@nixpkgs.nixlore.dev>
In-Reply-To: <125460.patch.4af9ec199f0b@nixpkgs.nixlore.dev>
References: <125460@nixpkgs.nixlore.dev> <125460.patch.4af9ec199f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125460#discussion_r644682146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-redis-lock/default.nix b/pkgs/development/python-modules/python-redis-lock/default.nix
> @@ -30,7 +31,7 @@ buildPythonPackage rec {
>    disabledTests = [
>      # https://github.com/ionelmc/python-redis-lock/issues/86
>      "test_no_overlap2"
> -  ];
> +  ] ++ lib.optionals stdenv.isDarwin [ "test_reset_signalizes" "test_reset_all_signalizes" ];

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
    "test_reset_signalizes"
    "test_reset_all_signalizes"
  ];
```
Why do these tests fail?
