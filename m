From: "straight-shoota" <straight-shoota@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 1.7 -> 1.8
Date: Tue, 18 Apr 2023 21:26:32 +0000
Message-ID: <226371.c1513813728@nixpkgs.nixlore.dev>
In-Reply-To: <226371@nixpkgs.nixlore.dev>
References: <226371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226371#issuecomment-1513813728
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we need to find out why these apps try to link `pcre`. With Crystal 1.8 that can only be the case if the compile flag `-Duse_pcre` was passed explicitly. There is also an implicit fallback to try `pcre` in case `pkg-config` is available but cannot find `pcre2` (see https://github.com/crystal-lang/crystal/blob/e12da898359eed1c72ada8c68c0fb5faa5afd569/src/regex/engine.cr).
Maybe this fallback could be triggered in the nix environment?
Then it would probably be best to disable it with this patch:
```diff
--- i/src/regex/engine.cr
+++ w/src/regex/engine.cr
@@ -1,8 +1,5 @@
-# The following condition ensures that the engine selection respects `-Duse_pcre2`/`-Duse_pcre`,
-# and if none is given it tries to check for availability of `libpcre2` with `pkg-config`.
-# If `pkg-config` is unavailable, the default is PCRE2. If `pkg-config` is available but
-# has no information about a `libpcre2` package, it falls back to PCRE.
-{% if flag?(:use_pcre2) || (!flag?(:use_pcre) && (flag?(:win32) || `hash pkg-config 2> /dev/null && (pkg-config --silence-errors --modversion libpcre2-8 || printf %s false) || true` != "false")) %}
+# The following condition ensures that the engine selection respects `-Duse_pcre2`/`-Duse_pcre`.
+{% if flag?(:use_pcre2) || !flag?(:use_pcre) %}
   require "./pcre2"

   # :nodoc:
```
