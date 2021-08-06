From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: fix qt5 selection, cleanup
Date: Fri, 06 Aug 2021 11:20:10 +0000
Message-ID: <132860.rc684157377@nixpkgs.nixlore.dev>
In-Reply-To: <132860.patch.6d0da63aecb7@nixpkgs.nixlore.dev>
References: <132860@nixpkgs.nixlore.dev> <132860.patch.6d0da63aecb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132860#discussion_r684157377
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27543,7 +27543,7 @@ in
>  
>    taskopen = callPackage ../applications/misc/taskopen { };
>  
> -  tdesktop = qt5.callPackage ../applications/networking/instant-messengers/telegram/tdesktop {
> +  tdesktop = libsForQt5.callPackage ../applications/networking/instant-messengers/telegram/tdesktop {
>      inherit (xorg) libpthreadstubs libXdmcp;

BTW, is there any difference between using `qt5.callPackage` and `libsForQt5.callPackage`?

Both produced the same .drv file

The former allows overriding. For example, to use modern `tdesktop` on ancient NixOS:  `(pkgs.qt515.override {stdenv = pkgs.gcc10Stdenv;}).callPackage ./tdesktop { }; `. This will not work with `libsForQt515`

Does `libsForQt5.callPackage` have any advantage over `qt5.callPackage` ?
Why all-packages.nix have more `libsForQt5.callPackage` than  `qt5.callPackage` ?
