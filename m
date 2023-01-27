From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poke: 2.4 -> 3.0
Date: Fri, 27 Jan 2023 08:37:15 +0000
Message-ID: <212675.c1406180417@nixpkgs.nixlore.dev>
In-Reply-To: <212675@nixpkgs.nixlore.dev>
References: <212675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212675#issuecomment-1406180417
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails earlier on f80ac848e3d6f0c12c52758c0f25c10c97ca3b62 (master 20min before): [log.txt](https://github.com/NixOS/nixpkgs/files/10517013/log.txt)


```
libtool: link: (cd lib/.libs/libgnulib--partial.lax/libgnulib-extension--partial.a && ar x "/private/tmp/nix-build-poke-3.0.drv-0/poke-3.0/jitter/lib/.libs/libgnulib-extension--partial.a")
Undefined symbols for architecture arm64:
  "_jitter_print_context_kind_destroy", referenced from:
      _jitter_print_libtextstyle_finalize in libjitter-libtextstyle.a(jitter-print-libtextstyle.o)
  "_jitter_print_context_kind_make_trivial", referenced from:
      _jitter_print_libtextstyle_initialize in libjitter-libtextstyle.a(jitter-print-libtextstyle.o)
  "_jitter_print_context_make", referenced from:
      _jitter_print_context_make_libtextstyle in libjitter-libtextstyle.a(jitter-print-libtextstyle.o)
     (maybe you meant: _jitter_print_context_make_libtextstyle)
  "_ostream_flush", referenced from:
      _jitter_print_context_libtextstyle_flush in libjitter-libtextstyle.a(jitter-print-libtextstyle.o)
  "_ostream_write_mem", referenced from:
      _jitter_print_context_libtextstyle_print_chars in libjitter-libtextstyle.a(jitter-print-libtextstyle.o)
  "_styled_ostream_begin_use_class", referenced from:
      _jitter_print_context_libtextstyle_begin_decoration in libjitter-libtextstyle.a(jitter-print-libtextstyle.o)
  "_styled_ostream_end_use_class", referenced from:
      _jitter_print_context_libtextstyle_end_decoration in libjitter-libtextstyle.a(jitter-print-libtextstyle.o)
  "_styled_ostream_set_hyperlink", referenced from:
      _jitter_print_context_libtextstyle_begin_decoration in libjitter-libtextstyle.a(jitter-print-libtextstyle.o)
      _jitter_print_context_libtextstyle_end_decoration in libjitter-libtextstyle.a(jitter-print-libtextstyle.o)
ld: symbol(s) not found for architecture arm64
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [Makefile:7050: non-convenience-lib/libjitter-libtextstyle.la] Error 1
make[3]: *** Waiting for unfinished jobs....
Undefined symbols for architecture arm64:
  "_add_history", referenced from:
      _jitter_readline in libjitter-readline.a(jitter-readline.o)
  "_readline", referenced from:
      _jitter_readline in libjitter-readline.a(jitter-readline.o)
     (maybe you meant: _jitter_readline)
ld: symbol(s) not found for architecture arm64
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
