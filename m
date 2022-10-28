From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binfmt armv7 not working on aarch64 linux on Apple M1 CPU
Date: Fri, 28 Oct 2022 23:09:00 +0000
Message-ID: <171297.c1295623130@nixpkgs.nixlore.dev>
In-Reply-To: <171297@nixpkgs.nixlore.dev>
References: <171297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171297#issuecomment-1295623130
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@patryk4815 Are you still having this issue?

On my `x86_64-linux` machine, `/run/binfmt/armv7l-linux` is a symlink to a binary and not a bash script as you posted above. However, I still cannot run `armv7l` binaries directly:

```
$ nix build nixpkgs#pkgsCross.armv7l-hf-multiplatform.hello

$ ./result/bin/hello 
bash: ./result/bin/hello: cannot execute binary file: Exec format error

$ qemu-arm ./result/bin/hello
Hello, world!
```

whereas I can with `aarch64`:

```
$ nix build nixpkgs#pkgsCross.aarch64-multiplatform.hello

$ ./result/bin/hello
Hello, world!

$ qemu-aarch64 ./result/bin/hello
Hello, world!
```
