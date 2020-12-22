From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error on executing binary file: No such file or directory
Date: Tue, 22 Dec 2020 14:56:05 +0000
Message-ID: <107375.c749580559@nixpkgs.nixlore.dev>
In-Reply-To: <107375@nixpkgs.nixlore.dev>
References: <107375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107375#issuecomment-749580559
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because NixOS avoids global state and therefore doesn't install the binary interpreter `ld-linux.so` and generally libraries to the default locations as on other Linux distribution. This means that dynamically linked binaries built elsewhere won't run out of the box, however: The behavior you are experiencing is expected and not a bug.

You can use [patchelf](https://github.com/NixOS/patchelf) to get foreign binaries to work on NixOS.

You can show the interpreter of the binary like this:

```
nix-shell -p patchelf --run "patchelf --print-interpreter ./node_modules/gentype/gentype.exe
```

The “No such file or directory” error is a bit misleading: It means the used interpreter is missing, usually `/usr/lib/ld-linux.so` or `/lib/ld-linux.so`.

For binaries properly built and packaged for NixOS, you'll see that the correct interpreter version from `/nix/store` is used:

```
$ nix-shell -p patchelf --run "patchelf --print-interpreter \$(which mkdir)"
/nix/store/9l06v7fc38c1x3r2iydl15ksgz0ysb82-glibc-2.32/lib/ld-linux-x86-64.so.2
```

Note that using `--set-interpreter` might not do the trick altogether. Depending on what you are trying to achieve it's probably best to write a nix expression building and [fixing up the binary](https://nixos.org/manual/nixpkgs/stable/#ssec-fixup-phase) you have, since its `rpath` will probably also need to be adjusted to use libraries from `/nix/store/`.

Unfortunately I don't know that much about how to best package node.js packages with distributed binaries and `nodePackages` doesn't contain `gentype`, but you could maybe achieve your goal with the help of [`node2nix`](https://github.com/svanderburg/node2nix).
