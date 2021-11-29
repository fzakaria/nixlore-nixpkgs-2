From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-17_x: 17.0.1 -> 17.1.0
Date: Mon, 29 Nov 2021 02:07:07 +0000
Message-ID: <145865.c981228409@nixpkgs.nixlore.dev>
In-Reply-To: <145865@nixpkgs.nixlore.dev>
References: <145865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145865#issuecomment-981228409
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same output:

```
../deps/openssl/openssl/crypto/ct/ct_log.c:173:15: error: use of undeclared identifier 'OPENSSLDIR'; did you mean 'OPENSSL_die'?
      fpath = CTLOG_FILE;
              ^
../deps/openssl/openssl/include/internal/cryptlib.h:71:35: note: expanded from macro 'CTLOG_FILE'
#  define CTLOG_FILE              OPENSSLDIR "/ct_log_list.cnf"
                                  ^
../deps/openssl/config/./archs/darwin64-arm64-cc/asm/include/openssl/crypto.h:413:20: note: 'OPENSSL_die' declared here
ossl_noreturn void OPENSSL_die(const char *assertion, const char *file, int line);
                   ^
../deps/openssl/openssl/crypto/ct/ct_log.c:173:13: warning: incompatible pointer types assigning to 'const char *' from 'void (const char *, const char *, int)' [-Wincompatible-pointer-types]
      fpath = CTLOG_FILE;
            ^ ~~~~~~~~~~
../deps/openssl/openssl/crypto/ct/ct_log.c:173:15: error: expected ';' after expression
      fpath = CTLOG_FILE;
              ^
../deps/openssl/openssl/include/internal/cryptlib.h:71:46: note: expanded from macro 'CTLOG_FILE'
#  define CTLOG_FILE              OPENSSLDIR "/ct_log_list.cnf"
                                             ^
1 warning and 2 errors generated.
make[1]: *** [deps/openssl/openssl.target.mk:1137: /private/tmp/nix-build-nodejs-17.1.0.drv-0/node-v17.1.0/out/Release/obj.target/openssl/deps/openssl/openssl/crypto/ct/ct_log.o] Error 1
make[1]: *** Waiting for unfinished jobs....
rm f9008f51be9a617a6690f2c4af33c9c602c4a5da.intermediate
make: *** [Makefile:110: node] Error 2
error: builder for '/nix/store/yv30gnfkjk4zm95bx8zsp07yqbcbc5vk-nodejs-17.1.0.drv' failed with exit code 2
```
