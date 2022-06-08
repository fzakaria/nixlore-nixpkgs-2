From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mitscheme fail to build
Date: Wed, 08 Jun 2022 07:46:06 +0000
Message-ID: <176857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176857
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *mitscheme*
`nix-env -iA nixos.mitscheme`
### Build log
```
In file included from chacha12.c:49:
chacha.i:80:22: error: argument 1 of type 'uint8_t *' {aka 'unsigned char *'} declared as a pointer [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Warray-parameter=-Werror=array-parameter=8;;]
   80 | chacha_core(uint8_t *out, const uint8_t *in, const uint8_t *k,
      |             ~~~~~~~~~^~~
In file included from chacha.i:34,
                 from chacha12.c:49:
chacha.h:44:23: note: previously declared as an array 'uint8_t[64]' {aka 'unsigned char[64]'}
   44 | void    chacha12_core(uint8_t[chacha_core_OUTPUTBYTES],
      |                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from chacha12.c:49:
chacha.i:80:42: error: argument 2 of type 'const uint8_t *' {aka 'const unsigned char *'} declared as a pointer [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Warray-parameter=-Werror=array-parameter=8;;]
   80 | chacha_core(uint8_t *out, const uint8_t *in, const uint8_t *k,
      |                           ~~~~~~~~~~~~~~~^~
In file included from chacha.i:34,
                 from chacha12.c:49:
chacha.h:45:13: note: previously declared as an array 'const uint8_t[16]' {aka 'const unsigned char[16]'}
   45 |             const uint8_t[chacha_core_INPUTBYTES],
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from chacha12.c:49:
chacha.i:80:61: error: argument 3 of type 'const uint8_t *' {aka 'const unsigned char *'} declared as a pointer [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Warray-parameter=-Werror=array-parameter=8;;]
   80 | chacha_core(uint8_t *out, const uint8_t *in, const uint8_t *k,
      |                                              ~~~~~~~~~~~~~~~^
In file included from chacha.i:34,
                 from chacha12.c:49:
chacha.h:46:13: note: previously declared as an array 'const uint8_t[32]' {aka 'const unsigned char[32]'}
   46 |             const uint8_t[chacha_core_KEYBYTES],
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from chacha12.c:49:
chacha.i:81:20: error: argument 4 of type 'const uint8_t *' {aka 'const unsigned char *'} declared as a pointer [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Warray-parameter=-Werror=array-parameter=8;;]
   81 |     const uint8_t *c)
      |     ~~~~~~~~~~~~~~~^
In file included from chacha.i:34,
                 from chacha12.c:49:
chacha.h:47:13: note: previously declared as an array 'const uint8_t[16]' {aka 'const unsigned char[16]'}
   47 |             const uint8_t[chacha_core_CONSTBYTES]);
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[1]: *** [Makefile:182: chacha12.o] Error 1
make[1]: Leaving directory '/build/mit-scheme-11.2/src/microcode'
make: *** [Makefile:796: microcode/scheme] Error 2
error: builder for '/nix/store/ggsq5wn9pzx2layyjz45l447jypn3c26-mit-scheme-11.2.drv' failed with exit code 2;
       last 10 log lines:
       >       |     ~~~~~~~~~~~~~~~^
       > In file included from chacha.i:34,
       >                  from chacha12.c:49:
       > chacha.h:47:13: note: previously declared as an array 'const uint8_t[16]' {aka 'const unsigned char[16]'}
       >    47 |             const uint8_t[chacha_core_CONSTBYTES]);
       >       |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > cc1: all warnings being treated as errors
       > make[1]: *** [Makefile:182: chacha12.o] Error 1
       > make[1]: Leaving directory '/build/mit-scheme-11.2/src/microcode'
       > make: *** [Makefile:796: microcode/scheme] Error 2
```

### Notify maintainers
@Artturin @leungbk @SuperSandro2000 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.583.ca2629644d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(me): `""`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176857
