From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flake8-future-import: fix build
Date: Thu, 15 Oct 2020 05:15:50 +0000
Message-ID: <100533.rc505168855@nixpkgs.nixlore.dev>
In-Reply-To: <100533.patch.01d7285cbb60@nixpkgs.nixlore.dev>
References: <100533@nixpkgs.nixlore.dev> <100533.patch.01d7285cbb60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100533#discussion_r505168855
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flake8-future-import/default.nix b/pkgs/development/python-modules/flake8-future-import/default.nix
> @@ -20,7 +20,7 @@ buildPythonPackage rec {
>    # Upstream disables this test case naturally on python 3, but it also fails
>    # inside NixPkgs for python 2. Since it's going to be deleted, we just skip it
>    # on py2 as well.
> -  patches = lib.optionals isPy27 [ ./skip-test.patch ];
> +  patches = lib.optionals isPy38 [ ./fix-annotations-version.patch ] ++ lib.optionals isPy27 [ ./skip-test.patch ];

getting kind of long
```suggestion
  patches = lib.optionals isPy38 [ ./fix-annotations-version.patch ]
    ++ lib.optionals isPy27 [ ./skip-test.patch ];
```
