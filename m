From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: 3.4.1 -> 3.7.10
Date: Wed, 01 Jul 2020 10:54:14 +0000
Message-ID: <91589.rc448282323@nixpkgs.nixlore.dev>
In-Reply-To: <91589.patch.4ec15456b333@nixpkgs.nixlore.dev>
References: <91589@nixpkgs.nixlore.dev> <91589.patch.4ec15456b333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91589#discussion_r448282323
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
> @@ -1,29 +1,23 @@
> [...]
> -    ./fix-debug-prefix-map-suite.patch
> -    ./skip-fs-dependent-test.patch
> -  ];
> -
> -  postPatch = ''
> -    substituteInPlace Makefile.in --replace 'objs) $(extra_libs)' 'objs)'
> -  '';
> +  preConfigure = "./autogen.sh";

With `autoreconfHook` in `nativeBuildInputs`, this can be removed.
