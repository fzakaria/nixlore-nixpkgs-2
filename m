From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libressl: default to 3.5
Date: Thu, 07 Jul 2022 19:57:17 +0000
Message-ID: <180404.c1178154967@nixpkgs.nixlore.dev>
In-Reply-To: <180404@nixpkgs.nixlore.dev>
References: <180404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180404#issuecomment-1178154967
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`darwin.network_cmds` fails to build on macos 10.15:

```
builder for '/nix/store/vdpvig39plwqmqybmc5bbmqvalma07v2-network_cmds-481.20.1.drv' failed with exit code 1; last 10 log lines:
  /nix/store/gbica27adwv17rj1x1cvnxw2xidw4x7h-libressl-3.5.3-dev/include/openssl/ossl_typ.h:120:16: note: forward declaration of 'struct env_md_ctx_st'
  typedef struct env_md_ctx_st EVP_MD_CTX;
                 ^
  1 warning and 3 errors generated.

  ** BUILD FAILED **

  The following build commands failed:
      CompileC /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Intermediates/network_cmds.build/Release/unbound.build/Objects-normal/x86_64/val_secalgo.o unbound/validator/val_secalgo.c normal x86_64 c com.apple.compilers.llvm.clang.1_0.compiler
  (1 failure)

```

@ofborg build darwin.network_cmds
