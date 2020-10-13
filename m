From: "pltanton" <pltanton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fido2luks: 0.2.3 -> 0.2.15
Date: Tue, 13 Oct 2020 20:33:59 +0000
Message-ID: <100418.c707993126@nixpkgs.nixlore.dev>
In-Reply-To: <100418@nixpkgs.nixlore.dev>
References: <100418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100418#issuecomment-707993126
X-GitHub-Login: pltanton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just find out, that init.rd script not works with fresh version properly.
https://github.com/NixOS/nixpkgs/blob/420f89ceb267b461eed5d025b6c3c0e57703cc5c/nixos/modules/system/boot/luksroot.nix#L407

It fails with 
```
[    2.585602] stage-1-init: Waiting for your FIDO2 device...
[    2.586584] random: fido2luks: uninitialized urandom read (16 bytes read)
[    2.587060] random: fido2luks: uninitialized urandom read (4 bytes read)
[    2.587535] stage-1-init: IoError { cause: Os { code: 6, kind: Other, message: "No such device or address" } }
[    2.587750] stage-1-init: No FIDO2 key found, falling back to normal open procedure
```

Also, if I pass `-i` flag the argument `--salt` is ignored. Actually I don't understand why we need an interactive mode here if we already read salt few lines before.

@mmahut could you explain, please, why `-i` had been put here?

UPD: Removing this options make token works like a charm. I also add it to commit.
