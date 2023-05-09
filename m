From: "matrss" <matrss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getoptions: Don't require busybox on macOS
Date: Tue, 09 May 2023 17:47:29 +0000
Message-ID: <230869.rc1188942229@nixpkgs.nixlore.dev>
In-Reply-To: <230869.patch.c05657e6086c@nixpkgs.nixlore.dev>
References: <230869@nixpkgs.nixlore.dev> <230869.patch.c05657e6086c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230869#discussion_r1188942229
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/getoptions/default.nix b/pkgs/tools/misc/getoptions/default.nix
> @@ -15,13 +15,16 @@ stdenvNoCC.mkDerivation rec {
>  
>    doCheck = true;
>  
> -  nativeCheckInputs = [ shellcheck shellspec busybox-sandbox-shell ksh mksh yash zsh ];
> +  nativeCheckInputs = [ shellcheck shellspec ksh mksh yash zsh ]

```suggestion
  nativeCheckInputs = [ shellspec ksh mksh yash zsh ]
```

Since we remove the `check` checkTarget below the shellcheck dependency is not needed anymore. It should be removed in line 1 as well.
