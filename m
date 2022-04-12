From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: 2.4.6 -> 2.4.7
Date: Tue, 12 Apr 2022 03:12:40 +0000
Message-ID: <167071.rc847905367@nixpkgs.nixlore.dev>
In-Reply-To: <167071.rc847787642@nixpkgs.nixlore.dev>
References: <167071@nixpkgs.nixlore.dev> <167071.rc847787642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167071#discussion_r847905367
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
> @@ -8,20 +10,16 @@
> [...]
>    outputs = [ "out" "lib" ];
>  
> -  patches = [
> -    # Suport macOS version 11.0
> -    # https://lists.gnu.org/archive/html/libtool-patches/2020-06/msg00001.html
> -    ./libtool2-macos11.patch
> -  ];
> +  FILECMD = "${file}/bin/file";

Yes; the `FILECMD` was introduced in libtool 2.4.7 in order to fix the fact that `/usr/bin/file` was a hardwired path in earlier versions.  I will add a comment.
