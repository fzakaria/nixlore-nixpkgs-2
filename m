From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json-glib: fix build issue on clang 11
Date: Wed, 10 Feb 2021 21:28:03 +0000
Message-ID: <112615.c777047896@nixpkgs.nixlore.dev>
In-Reply-To: <112615@nixpkgs.nixlore.dev>
References: <112615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112615#issuecomment-777047896
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused with the build failures:

```
building '/nix/store/7zspqdx4y2ijl80hgnjkr68nba30b1r2-8c5fabe962b7337066dac7a697d23fce257a5d64.patch.drv'...

trying https://github.com/GNOME/json-glib/commit/8c5fabe962b7337066dac7a697d23fce257a5d64.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1147  100  1147    0     0   5120      0 --:--:-- --:--:-- --:--:--  5120
hash mismatch in fixed-output derivation '/nix/store/mby5sqk12a2kvsjrmy4ygcih3vizafsa-8c5fabe962b7337066dac7a697d23fce257a5d64.patch':
  wanted: sha256:0023k8jn8k68rs54li0gf5pdcx7rxwr40algf1w0px8mg2nda0g0
  got:    sha256:0y6jwvb52i8q0hpp58lx49nj59ii59rs980ib8i3v2nmjz9qfy34
cannot build derivation '/nix/store/il1s94nnichrh10g65f9rnsw7iizbzlm-json-glib-1.4.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/il1s94nnichrh10g65f9rnsw7iizbzlm-json-glib-1.4.4.drv' failed
```

The patch doesn't look complete:

```
ivan@vm:~/nixpkgs$ cat /nix/store/mby5sqk12a2kvsjrmy4ygcih3vizafsa-8c5fabe962b7337066dac7a697d23fce257a5d64.patch
--- a/json-glib/json-scanner.c
+++ b/json-glib/json-scanner.c
@@ -925,7 +925,7 @@

     case G_TOKEN_SYMBOL:
       if (scanner->config->symbol_2_token)
-	*token_p = (GTokenType) value_p->v_symbol;
+	*token_p = GPOINTER_TO_INT (value_p->v_symbol);
       break;

     case G_TOKEN_BINARY:
```

The downloaded patch doesn't have a header:

* https://github.com/GNOME/json-glib/commit/8c5fabe962b7337066dac7a697d23fce257a5d64.patch

And if I prefetch it, the shasum is the one I provided:

```
ivan@vm:~/nixpkgs$ sudo nix-prefetch-url https://github.com/GNOME/json-glib/commit/8c5fabe962b7337066dac7a697d23fce257a5d64.patch
[0.0 MiB DL]
path is '/nix/store/ckjhzi8d5n128g6iahv5v55ysa8a4nxp-8c5fabe962b7337066dac7a697d23fce257a5d64.patch'
0023k8jn8k68rs54li0gf5pdcx7rxwr40algf1w0px8mg2nda0g0
```

Seems like `nix-prefetch-url` doesn't work with fetchpatch.

I rebased into `staging` and re-pushed.
