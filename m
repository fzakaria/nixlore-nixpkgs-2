From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.powerline: fix build on darwin
Date: Tue, 09 Feb 2021 22:24:53 +0000
Message-ID: <112584.rc573290891@nixpkgs.nixlore.dev>
In-Reply-To: <112584.patch.5c53c07528c3@nixpkgs.nixlore.dev>
References: <112584@nixpkgs.nixlore.dev> <112584.patch.5c53c07528c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112584#discussion_r573290891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/powerline/default.nix b/pkgs/development/python-modules/powerline/default.nix
> @@ -29,8 +30,7 @@ buildPythonPackage rec {
>      hglib
>      pygit2
>      pyuv
> -    i3ipc
> -  ];
> +  ] ++ lib.optionals (!stdenv.isDarwin) i3ipc;

```suggestion
  ] ++ lib.optionals (!stdenv.isDarwin) [ i3ipc ];
```
