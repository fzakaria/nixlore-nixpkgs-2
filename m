From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spidermonkey: update to 102 and fix build under macOS
Date: Tue, 05 Jul 2022 22:16:55 +0000
Message-ID: <179822.c1175556043@nixpkgs.nixlore.dev>
In-Reply-To: <179822@nixpkgs.nixlore.dev>
References: <179822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179822#issuecomment-1175556043
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt it simple fails on configure stage because icu / nsr can't be used from system if it bootstraped from scratch.

Like this one:
```
checking whether the C++ compiler supports -fno-sized-deallocation... yes
checking whether the C++ compiler supports -fno-aligned-new... yes
checking for llvm_profdata... /nix/store/9pask9ykv807hz23qpjvcslphhv59ljq-llvm-14.0.1/bin/llvm-profdata
ERROR: --with-system-nspr is not supported with bootstrapped sysroot. Drop the option, or use --without-sysroot or --disable-bootstrap
```
