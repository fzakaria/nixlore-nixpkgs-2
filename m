From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php74.extensions.iconv: fix error signalling
Date: Sun, 23 May 2021 21:16:27 +0000
Message-ID: <124075.c846625572@nixpkgs.nixlore.dev>
In-Reply-To: <124075@nixpkgs.nixlore.dev>
References: <124075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124075#issuecomment-846625572
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I also noticed `iconv supports //IGNORE... no`. Not sure if it is a problem.

Isolated test:
```nix
with import <nixpkgs> { };
with pkgs;

let
  # From PHP: https://github.com/php/php-src/blob/59522ba968d9e736c8c1bc80aa96c5d336b4f979/ext/iconv/config.m4#L128-L143
  testSrc = writeText "test.c" ''
    /* confdefs.h */
    #define PACKAGE_NAME ""
    #define PACKAGE_TARNAME ""
    #define PACKAGE_VERSION ""
    #define PACKAGE_STRING ""
    #define PACKAGE_BUGREPORT ""
    #define PACKAGE_URL ""
    #define HAVE_ICONV 1
    #define HAVE_GLIBC_ICONV 1
    #define PHP_ICONV_IMPL "glibc"
    #define ICONV_SUPPORTS_ERRNO 1
    /* end confdefs.h.  */

    #include <iconv.h>
    #include <stdlib.h>

    int main() {
      iconv_t cd = iconv_open( "UTF-8//IGNORE", "UTF-8" );
      char *in_p = "\xC3\xC3\xC3\xB8";
      size_t in_left = 4, out_left = 4096;
      char *out = malloc(out_left);
      char *out_p = out;
      size_t result = iconv(cd, (char **) &in_p, &in_left, (char **) &out_p, &out_left);
      if(result == (size_t)-1) {
        return 1;
      }
      return 0;
    }

  '';
in runCommand "iconv-errno" {
    buildInputs = [ gcc ];
  } ''
    cc \
      ${testSrc} -o test

    ./test

    echo status=$?
    touch $out
  ''
```
