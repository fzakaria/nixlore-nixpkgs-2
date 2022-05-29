From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Sun, 29 May 2022 19:34:35 +0000
Message-ID: <168413.rc884315082@nixpkgs.nixlore.dev>
In-Reply-To: <168413.rc884171035@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev> <168413.rc884171035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#discussion_r884315082
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/common-path.nix b/pkgs/stdenv/common-path.nix
> @@ -12,4 +12,12 @@
> [...]
> +
> +  # The `file` command is added here because an enormous number of
> +  # packages have a vendored dependency upon `file` in their
> +  # `./configure` script, due to libtool<=2.4.6, or due to
> +  # libtool>=2.4.7 in which the package author decided to set FILECMD
> +  # when running libtoolize.  In fact, file-5.4.6 *depends on itself*
> +  # and tries to invoke `file` from its own ./configure script.
> +  pkgs.file

> a comment like
> 
> https://github.com/NixOS/nixpkgs/blob/89a3d054790bbcf6c9d73394cd1c541466c5a7c8/pkgs/tools/compression/gzip/default.nix#L7-L10
> 
> should be added to file.

https://github.com/NixOS/nixpkgs/pull/175343
