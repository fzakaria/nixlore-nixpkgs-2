From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_43_=E2=86=92_44?=
Date: Thu, 23 Mar 2023 22:49:57 +0000
Message-ID: <218143.c1482012904@nixpkgs.nixlore.dev>
In-Reply-To: <218143@nixpkgs.nixlore.dev>
References: <218143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218143#issuecomment-1482012904
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building my nixos config and I get this error:

Details
```
error: builder for '/nix/store/gk35rizsjkby86awcl9a29ba2b5n55dd-dee-unstable-2017-06-16.drv' failed with exit code 2;
       last 10 log lines:
       >       |   ^~~~~~~~~~~~~
       > cc1: all warnings being treated as errors
       > make[3]: *** [Makefile:857: libdee_1_0_la-dee-icu-term-filter.lo] Error 1
       > make[3]: *** Waiting for unfinished jobs....
       > make[3]: Leaving directory '/build/dee/src'
       > make[2]: *** [Makefile:552: all] Error 2
       > make[2]: Leaving directory '/build/dee/src'
       > make[1]: *** [Makefile:527: all-recursive] Error 1
       > make[1]: Leaving directory '/build/dee'
       > make: *** [Makefile:433: all] Error 2
       For full logs, run 'nix log /nix/store/gk35rizsjkby86awcl9a29ba2b5n55dd-dee-unstable-2017-06-16.drv'.
```
Looks like a warning gets treated as an error. Here is a more detailed excerpt:

Details
```
  CC       libdee_1_0_la-dee-icu-term-filter.lo
In file included from /nix/store/67vsdx3mzmlws0idirfxr43xg0q4p2kl-glib-2.76.1-dev/include/glib-2.0/glib/giochannel.h:36,
                 from /nix/store/67vsdx3mzmlws0idirfxr43xg0q4p2kl-glib-2.76.1-dev/include/glib-2.0/glib.h:56,
                 from dee-icu.h:23,
                 from dee-icu-term-filter.c:30:
dee-icu-term-filter.c: In function 'print_error':
/nix/store/67vsdx3mzmlws0idirfxr43xg0q4p2kl-glib-2.76.1-dev/include/glib-2.0/glib/gstring.h:72:5: error: ignoring return value of 'g_string_free_and_steal' declared with attribute 'warn_unused_result>
   68 |   (__builtin_constant_p (free_segment) ?        \
      |   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |     ((free_segment) ?                           \
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |       (g_string_free) ((str), (free_segment)) : \
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   71 |       g_string_free_and_steal (str))            \
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   72 |     :                                           \
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   73 |     (g_string_free) ((str), (free_segment)))
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
dee-icu-term-filter.c:104:3: note: in expansion of macro 'g_string_free'
  104 |   g_string_free (str, FALSE);
      |   ^~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[3]: *** [Makefile:857: libdee_1_0_la-dee-icu-term-filter.lo] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory '/build/dee/src'
make[2]: *** [Makefile:552: all] Error 2
make[2]: Leaving directory '/build/dee/src'
make[1]: *** [Makefile:527: all-recursive] Error 1
make[1]: Leaving directory '/build/dee'
make: *** [Makefile:433: all] Error 2
```
