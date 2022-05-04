From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdb: 11.2 -> 12.1
Date: Wed, 04 May 2022 18:41:43 +0000
Message-ID: <171216.rc865155202@nixpkgs.nixlore.dev>
In-Reply-To: <171216.rc864437009@nixpkgs.nixlore.dev>
References: <171216@nixpkgs.nixlore.dev> <171216.rc864437009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171216#discussion_r865155202
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/debug-info-from-env.patch b/pkgs/development/tools/misc/gdb/debug-info-from-env.patch
> @@ -1,24 +1,21 @@
> [...]
> -+  if (debug_file_directory != NULL)
> +-    = relocate_gdb_directory (DEBUGDIR, DEBUGDIR_RELOCATABLE);
> ++  const char * nix_debug = getenv ("NIX_DEBUG_INFO_DIRS");
> ++  if (nix_debug != NULL)
>  +    // This might be updated later using
>  +    // $ set debug-file-directory /to/some/path
>  +    // which will use xfree. We must then have a xmallocated
>  +    // copy of the string that can be xfeed later.

Good point! The comment is completely obsolete as `gdb` switched from `malloc()` to `std::string`. Dropped the comment entirely.
