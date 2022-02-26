From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pridecat: init at unstable-2020-06-19
Date: Sat, 26 Feb 2022 13:38:14 +0000
Message-ID: <161140.rc815311935@nixpkgs.nixlore.dev>
In-Reply-To: <161140.patch.3e3d28cc36e3@nixpkgs.nixlore.dev>
References: <161140@nixpkgs.nixlore.dev> <161140.patch.3e3d28cc36e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161140#discussion_r815311935
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pridecat/default.nix b/pkgs/tools/misc/pridecat/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lunasorcery";
> +    repo = "pridecat";
> +    rev = "92396b11459e7a4b5e8ff511e99d18d7a1589c96";
> +    sha256 = "sha256-PyGLbbsh9lFXhzB1Xn8VQ9zilivycGFEIc7i8KXOxj8=";
> +  };
> +
> +  patches = [ ./fix_install.patch ];

There should be a comment summarizing why the patch is needed. E.g:
```suggestion
  # fixes the install path in the Makefile
  patches = [ ./fix_install.patch ];
```
