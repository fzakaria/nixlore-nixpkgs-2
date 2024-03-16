From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: ssm-agent installed by default on Amazon Images
Date: Sat, 16 Mar 2024 08:06:44 +0000
Message-ID: <222637.c2001901002@nixpkgs.nixlore.dev>
In-Reply-To: <222637@nixpkgs.nixlore.dev>
References: <222637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222637#issuecomment-2001901002
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a PR up for this: #294493

It's not enough for AWS Image Builder, which utilizes AWS SSM agent.

@arianvp, it crashes on the first line because of `#!/bin/bash`. Ok, we can ~~solve~~ overcome it with `ln -s /run/current-system/sw/bin/bash /bin/bash`. Further it requires `cloud-init` executable. Ok, I solved it with a combination of `services.cloud-init.enable = true` and `cloud-init` system package (however, `cloud-config.service` and `apply-ec2-data.service` definitely overlap). Then it downloads `/tmp/imagebuilder/TaskOrchestratorAndExecutor/bootstrap.sh` executable, which exits with error:
```console
# /tmp/imagebuilder/TaskOrchestratorAndExecutor/awstoe
bash: /tmp/imagebuilder/TaskOrchestratorAndExecutor/awstoe: cannot execute: required file not found
```

Though, its library dependencies are satisfied:
```console
# ldd /tmp/imagebuilder/TaskOrchestratorAndExecutor/awstoe
        linux-vdso.so.1 (0x00007ffec3559000)
        libresolv.so.2 => /nix/store/1zy01hjzwvvia6h9dq5xar88v77fgh9x-glibc-2.38-44/lib/libresolv.so.2 (0x00007f3e0a473000)
        libpthread.so.0 => /nix/store/1zy01hjzwvvia6h9dq5xar88v77fgh9x-glibc-2.38-44/lib/libpthread.so.0 (0x00007f3e0a46e000)
        libc.so.6 => /nix/store/1zy01hjzwvvia6h9dq5xar88v77fgh9x-glibc-2.38-44/lib/libc.so.6 (0x00007f3e0a285000)
        /lib64/ld-linux-x86-64.so.2 => /nix/store/1zy01hjzwvvia6h9dq5xar88v77fgh9x-glibc-2.38-44/lib64/ld-linux-x86-64.so.2 (0x00007f3e0a486000)
```
