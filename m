From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 14 Aug 2023 12:18:42 +0000
Message-ID: <248547.rc1293386519@nixpkgs.nixlore.dev>
In-Reply-To: <248547.rc1293342733@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev> <248547.rc1293342733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#discussion_r1293386519
X-GitHub-Login: oxij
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

Well, it specifically means "I got this path from LD_LIBRARY_PATH", so I wanted a different value there. I guess, it would be cleaner to make up another enum value.
