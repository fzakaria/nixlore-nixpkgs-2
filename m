From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rng-tools: fix missing opensc reference
Date: Tue, 25 Jan 2022 23:03:27 +0000
Message-ID: <156730.c1021689620@nixpkgs.nixlore.dev>
In-Reply-To: <156730@nixpkgs.nixlore.dev>
References: <156730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156730#issuecomment-1021689620
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll have to re-read that again tomorrow and run some tests but the substitute on `rngd.c` may become useless once we patch the configure script (which is the better approach IMHO).

Because the configure script will set the env var `PKCS11_ENGINE` with our path to the nix store.

Then the Makefile will define:
```makefile
pkcs11_ENGINE = -DDEFAULT_PKCS11_ENGINE=\"$(PKCS11_ENGINE)\"
```

Then in `rngd.c` we have already defined what we need when evaluating:
```c
#ifndef DEFAULT_PKCS11_ENGINE
#define DEFAULT_PKCS11_ENGINE "/usr/lib64/opensc-pkcs11.so"
#endif
```
