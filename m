From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Program not found in $out/bin with generic builder
Date: Thu, 30 Jun 2022 08:41:09 +0000
Message-ID: <179684.c1170936565@nixpkgs.nixlore.dev>
In-Reply-To: <179684@nixpkgs.nixlore.dev>
References: <179684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179684#issuecomment-1170936565
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was an issue due to the lack of `autoPatchelfHook` on the upstream binary derivation, so the interpreter was wrong. Thanks @trofi.

Before patching the ELF, the interpreter was:

```
❯ lddtree result/bin/fastly
fastly => result/bin/fastly (interpreter => /lib64/ld-linux-x86-64.so.2)
    libpthread.so.0 => /lib64/libpthread.so.0
    libc.so.6 => /lib64/libc.so.6
        ld-linux-x86-64.so.2 => /lib64/ld-linux-x86-64.so.2
```

With the inclusion of the ELF patching, the interpreter is now the expected one:

```
❯ lddtree result/bin/fastly
fastly => result/bin/fastly (interpreter => /nix/store/d2bpliayddadf6lx6l1i04w265gqw8n6-glibc-2.34-210/lib/ld-linux-x86-64.so.2)
    libpthread.so.0 => /lib64/libpthread.so.0
    libc.so.6 => /lib64/libc.so.6
        ld-linux-x86-64.so.2 => /nix/store/d2bpliayddadf6lx6l1i04w265gqw8n6-glibc-2.34-210/lib/ld-linux-x86-64.so.2
```
