From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libiptcdata: build failure on aarch64-darwin since 2021
Date: Sun, 31 Jul 2022 17:35:07 +0000
Message-ID: <184280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184280
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build nixpkgs#libiptcdata`

### Build log
```
clang -DHAVE_CONFIG_H -I. -I.. -I.. -I../libiptcdata -DIPTC_LOCALEDIR=\""/nix/store/mqxjicaf1zn0iams8gh1avfhirk8mws7-libiptcdata-1.0.4/share/locale"\"    -g -O2 -g -Wall -Wmissing-declarations -Wmissing-prototypes -c main.c
main.c:101:14: error: use of undeclared identifier 'ICONV_CONST'
        iconv (ic, (ICONV_CONST char **)&str, &in_len, &a, &out_left);
                    ^
main.c:132:14: error: use of undeclared identifier 'ICONV_CONST'
        iconv (ic, (ICONV_CONST char **)&str, &in_len, &a, &w_left);
                    ^
main.c:566:14: warning: expression result unused [-Wunused-value]
        textdomain (IPTC_GETTEXT_PACKAGE);
                    ^~~~~~~~~~~~~~~~~~~~
../config.h:64:30: note: expanded from macro 'IPTC_GETTEXT_PACKAGE'
#define IPTC_GETTEXT_PACKAGE "iptc"
                             ^~~~~~
./i18n.h:34:31: note: expanded from macro 'textdomain'
#  define textdomain(String) (String)
                              ^~~~~~
main.c:567:18: warning: expression result unused [-Wunused-value]
        bindtextdomain (IPTC_GETTEXT_PACKAGE, IPTC_LOCALEDIR);
                        ^~~~~~~~~~~~~~~~~~~~
../config.h:64:30: note: expanded from macro 'IPTC_GETTEXT_PACKAGE'
#define IPTC_GETTEXT_PACKAGE "iptc"
                             ^~~~~~
./i18n.h:43:47: note: expanded from macro 'bindtextdomain'
#    define bindtextdomain(Domain,Directory) (Domain)
                                              ^~~~~~
2 warnings and 2 errors generated.
make[3]: *** [Makefile:368: main.o] Error 1
```
### Additional context

- Adding `buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];` fixes the issue.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184280
