From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 14 Aug 2023 11:27:09 +0000
Message-ID: <248547.rc1293342733@nixpkgs.nixlore.dev>
In-Reply-To: <248547.patch.5fe338f4f4bf@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev> <248547.patch.5fe338f4f4bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#discussion_r1293342733
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/ld-fallback.patch b/pkgs/development/libraries/glibc/ld-fallback.patch
> @@ -0,0 +1,275 @@
> [...]
> +@@ -2160,6 +2203,17 @@ _dl_map_object (struct link_map *loader, const char *name,
> + 	}
> + #endif
> +
> ++      /* Try the LD_FALLBACK_PATH environment variable.  */
> ++      /* Made by copying LD_LIBRARY_PATH snippet above followed by
> ++          %s/env_path_list/fallback_path_list/g
> ++          %s/LA_SER_LIBPATH/LA_SER_DEFAULT/g

Why this last substitution?

This tag is used for audits...  `LA_SER_LIBPATH` means "I got this path from an environment variable", which is probably the most accurate description for libraries loaded via `LD_FALLBACK_PATH`.
