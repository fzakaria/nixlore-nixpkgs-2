From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovim on armv7
Date: Tue, 05 Sep 2023 16:01:05 +0000
Message-ID: <253450.c1706901022@nixpkgs.nixlore.dev>
In-Reply-To: <253450@nixpkgs.nixlore.dev>
References: <253450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253450#issuecomment-1706901022
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `armv7-hf-multiplatform`:
```
$ cat /nix/store/5qamsfsv5jcvpqcs6ab647pl2k3bp9y1-ruby-armv7l-unknown-linux-gnueabihf3.1.4-msgpack-1.5.1-armv7l-unknown-linux-gnueabihf/lib/ruby/gems/3.1.0/extensions/x86_64-linux/3.1.0/msgpack-1.5.1/mkmf.log
LD_LIBRARY_PATH=.:/nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/lib "armv7l-unknown-linux-gnueabihf-gcc -o conftest -I/nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/x86_64-linux -I/nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby/backward -I/nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0 -I.    -O3 -fPIC conftest.c  -L. -L/nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/lib -Wl,-rpath,/nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/lib -L. -fstack-protector-strong -rdynamic -Wl,-export-dynamic -Wl,--no-as-needed     -Wl,-rpath,/nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/lib -L/nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/lib -lruby-3.1.4  -lm  -lc"
In file included from /nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby/internal/value.h:23,
                 from /nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby/internal/intern/class.h:24,
                 from /nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby/internal/anyargs.h:76,
                 from /nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby/ruby.h:26,
                 from /nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby.h:38,
                 from conftest.c:1:
/nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby/internal/static_assert.h:51:46: error: static assertion failed: "sizeof_long: SIZEOF_LONG == sizeof(long)"
   51 | # define RBIMPL_STATIC_ASSERT0 __extension__ _Static_assert
      |                                              ^~~~~~~~~~~~~~
/nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby/internal/static_assert.h:70:5: note: in expansion of macro 'RBIMPL_STATIC_ASSERT0'
   70 |     RBIMPL_STATIC_ASSERT0(expr, # name ": " # expr)
      |     ^~~~~~~~~~~~~~~~~~~~~
/nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby/internal/value.h:129:1: note: in expansion of macro 'RBIMPL_STATIC_ASSERT'
  129 | RBIMPL_STATIC_ASSERT(sizeof_long, SIZEOF_LONG == sizeof(long));
      | ^~~~~~~~~~~~~~~~~~~~
/nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby/internal/static_assert.h:51:46: error: static assertion failed: "sizeof_voidp: SIZEOF_VOIDP == sizeof(void *)"
   51 | # define RBIMPL_STATIC_ASSERT0 __extension__ _Static_assert
      |                                              ^~~~~~~~~~~~~~
/nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby/internal/static_assert.h:70:5: note: in expansion of macro 'RBIMPL_STATIC_ASSERT0'
   70 |     RBIMPL_STATIC_ASSERT0(expr, # name ": " # expr)
      |     ^~~~~~~~~~~~~~~~~~~~~
/nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby/internal/value.h:131:1: note: in expansion of macro 'RBIMPL_STATIC_ASSERT'
  131 | RBIMPL_STATIC_ASSERT(sizeof_voidp, SIZEOF_VOIDP == sizeof(void *));
      | ^~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby/internal/arithmetic/st_data_t.h:31,
                 from /nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby/internal/arithmetic.h:36,
                 from /nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby/ruby.h:27:
/nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby/st.h:58:14: error: size of array 'st_check_for_sizeof_st_index_t' is negative
   58 | typedef char st_check_for_sizeof_st_index_t[SIZEOF_VOIDP == (int)sizeof(st_index_t) ? 1 : -1];
      |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby/internal/config.h:22,
                 from /nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby/ruby.h:15:
/nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby/internal/memory.h: In function 'rb_mul_size_overflow':
/nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/x86_64-linux/ruby/config.h:222:28: error: '__int128' is not supported on this target
  222 | #define uint128_t unsigned __int128
      |                            ^~~~~~~~
/nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby/internal/memory.h:92:18: note: in expansion of macro 'uint128_t'
   92 | # define DSIZE_T uint128_t
      |                  ^~~~~~~~~
/nix/store/6iynbmq1yzx4ywicizda4g3q3fhmdf2k-ruby-3.1.4/include/ruby-3.1.0/ruby/internal/memory.h:528:23: note: in expansion of macro 'DSIZE_T'
  528 |     RB_GNUC_EXTENSION DSIZE_T da, db, c2;
      |                       ^~~~~~~
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: int main(int argc, char **argv)
4: {
5:   return !!argv[argc];
6: }
/* end */
```
