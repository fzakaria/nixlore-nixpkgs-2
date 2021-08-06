From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: fix qt5 selection, cleanup
Date: Fri, 06 Aug 2021 11:29:23 +0000
Message-ID: <132860.rc684162283@nixpkgs.nixlore.dev>
In-Reply-To: <132860.rc684157377@nixpkgs.nixlore.dev>
References: <132860@nixpkgs.nixlore.dev> <132860.rc684157377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132860#discussion_r684162283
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

I see that there are 2 namespaces for Qt's own libs and for 3rd party.
This is good.

My question is only about using `.callPackage` for cases like `tdesktop`, `cutter`, `gnuplot`, `yubikey-manager-qt`, `calibre`, `qbittorrent`, `virtualbox`, and other **apps**, not libs.
