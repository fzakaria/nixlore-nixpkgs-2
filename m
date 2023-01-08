From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qownnotes: add darwin support
Date: Sun, 08 Jan 2023 15:32:13 +0000
Message-ID: <208752.rc1064161911@nixpkgs.nixlore.dev>
In-Reply-To: <208752.rc1064136722@nixpkgs.nixlore.dev>
References: <208752@nixpkgs.nixlore.dev> <208752.rc1064136722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208752#discussion_r1064161911
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -1,29 +1,69 @@
> [...]
> -  nativeBuildInputs = [ qmake qttools ];
> +  dontWrapQtApps = true;
> 
> -  buildInputs = [ qtbase qtsvg qtdeclarative qtxmlpatterns qtwebsockets qtx11extras ]
> -    ++ lib.optionals stdenv.isLinux [ qtwayland ];
> +  preFixup = ''
> +      wrapQtApp "$out/bin/${appname}"
> +  '';

I don't get why this is needed. QOwnNotes (on the master branch) does not `dontWrapQtApps = true;` nor `preFixup`, yet is clearly wrapped:

```
$ file result/bin/QOwnNotes 
result/bin/QOwnNotes: a /nix/store/m45cjiwspshg01wrk2pln2qndasky23r-bash-5.1-p16/bin/bash -e script, ASCII text executable
```

Also, after removing qtwayland on darwin, the build still fails with

```
/nix/store/dljzajdq589id89i0a7ypdl9bhiicwg0-hook/nix-support/setup-hook: line 115: /nix/store/9x201hgq41mmmbxnvj6qgvkkws84gg8c-qownnotes-22.12.3/bin/qownnotes: Too many levels of symbolic links
```
