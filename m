From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode: cannot open terminal (posix_spawn failed: Permission denied)
Date: Mon, 06 Feb 2023 20:33:16 +0000
Message-ID: <214617.c1419712365@nixpkgs.nixlore.dev>
In-Reply-To: <214617@nixpkgs.nixlore.dev>
References: <214617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214617#issuecomment-1419712365
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mjibson We probably have a different problem here…

The same problem that also requires us to swap out the prebuilt `nodejs` before being able to use the remote server:

```
$ ./bin/e2816fe719a4026ffa1ee0189dc89bdfdbafb164/node_modules/node-pty/build/Release/spawn-helper: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, BuildID[sha1]=2130faeb2d0213c2a7ed0072726176ab45e17405, not stripped
```

Perhaps we should ask the VScode-nixos-service integrators to provide a fix for that?

@msteen and @mudrii are 2 maintainers I can find in my configs history. Not sure how many more variants of the script/service do exist.
