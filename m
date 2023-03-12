From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: Fix compilation w/ newer glib/gcc
Date: Sun, 12 Mar 2023 13:29:24 +0000
Message-ID: <220751.c1465200406@nixpkgs.nixlore.dev>
In-Reply-To: <220751@nixpkgs.nixlore.dev>
References: <220751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220751#issuecomment-1465200406
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not appear to be enough

```
In file included from /nix/store/xa7cna4ymrq7p67ykx1ddjlsigpqm0xp-glib-2.76.0-dev/include/glib-2.0/glib/giochannel.h:36,
                 from /nix/store/xa7cna4ymrq7p67ykx1ddjlsigpqm0xp-glib-2.76.0-dev/include/glib-2.0/glib.h:56,
                 from /build/gnucash-4.12/libgnucash/app-utils/file-utils.c:24:
/build/gnucash-4.12/libgnucash/app-utils/file-utils.c: In function 'gnc_getline':
/nix/store/xa7cna4ymrq7p67ykx1ddjlsigpqm0xp-glib-2.76.0-dev/include/glib-2.0/glib/gstring.h:72:5: error: ignoring return value of 'g_string_free_and_steal' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-result-Werror=unused-result8;;]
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
/build/gnucash-4.12/libgnucash/app-utils/file-utils.c:149:5: note: in expansion of macro 'g_string_free'
  149 |     g_string_free(gs, FALSE);
      |     ^~~~~~~~~~~~~
```
