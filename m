From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsCross.armv7l-hf-multiplatform.fail2ban`
Date: Fri, 21 Jul 2023 17:09:59 +0000
Message-ID: <243132.c1646006935@nixpkgs.nixlore.dev>
In-Reply-To: <243132@nixpkgs.nixlore.dev>
References: <243132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243132#issuecomment-1646006935
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (qemu binfmt emulation must be enabled for armv7l-linux, otherwise a different error occurs when cross-compiling)

Shouldn't be necessary.

At least one issue is that the cross target `python` is invoked for 2to3 conversion instead of native python.

```sh
error: builder for '/nix/store/q64zvj2kvkznw7js6p22x7q8qlg9vnnk-fail2ban-1.0.2-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 1;
       last 10 log lines:
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > patching script interpreter paths in fail2ban-2to3
       > fail2ban-2to3: interpreter directive changed from "#!/bin/bash" to "/nix/store/8fv91097mbh5049i9rglc73dx6kjg3qk-bash-5.2-p15/bin/bash"
       > /nix/store/gmp0lbjab6x4vsc3cc6fjb5j2d4772ga-python3-armv7l-unknown-linux-gnueabihf-3.10.12/bin/2to3: line 2: import: command not found
       > /nix/store/gmp0lbjab6x4vsc3cc6fjb5j2d4772ga-python3-armv7l-unknown-linux-gnueabihf-3.10.12/bin/2to3: line 3: from: command not found
```

I don't know how this should be fixed though.

Maybe related: https://github.com/NixOS/nixpkgs/issues/211340
