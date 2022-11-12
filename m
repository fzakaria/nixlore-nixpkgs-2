From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tpm2-tss-engine
Date: Sat, 12 Nov 2022 19:47:22 +0000
Message-ID: <107298.c1312558889@nixpkgs.nixlore.dev>
In-Reply-To: <107298@nixpkgs.nixlore.dev>
References: <107298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107298#issuecomment-1312558889
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@terlar I finally got a chance to test your packaging.

You have a syntax error in your posting.

```nix
    maintainers = lib.maintainers.terlar ];
```

should be

```nix
    maintainers = [ lib.maintainers.terlar ];
```

I noticed this error when testing `./result/bin/tpm2tss-genkey`.

```
./result/bin/tpm2tss-genkey key.priv
Could not load tpm2tss engine
```

This appears to be an issue with loading the shared object needed.

```
openat(AT_FDCWD, "/nix/store/dk9xkkxabg6mpcb3nahjg0pla75m69vq-openssl-1.1.1q/lib/engines-1.1/tpm2tss.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/dk9xkkxabg6mpcb3nahjg0pla75m69vq-openssl-1.1.1q/lib/engines-1.1/libtpm2tss.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
write(2, "Could not load tpm2tss engine\n", 30Could not load tpm2tss engine
```

~The required shared objects are under `result/lib/engines` and not `result/lib/engines-1.1`.~ Misread the path.
