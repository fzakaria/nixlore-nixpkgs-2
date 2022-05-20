From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp: remove trustme test dependency
Date: Fri, 20 May 2022 22:47:25 +0000
Message-ID: <173809.rc878583267@nixpkgs.nixlore.dev>
In-Reply-To: <173809.patch.e724ef20f899@nixpkgs.nixlore.dev>
References: <173809@nixpkgs.nixlore.dev> <173809.patch.e724ef20f899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173809#discussion_r878583267
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -67,7 +66,6 @@ buildPythonPackage rec {
>      pytest-mock
>      pytestCheckHook
>      re-assert

How about
```suggestion
    re-assert
  ] ++ lib.optionals stdenv.isLinux [
    trustme
  ];
```
?
