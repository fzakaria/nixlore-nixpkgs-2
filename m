From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: Enable '--with-termlib' & '--with-versioned-symbols'
Date: Tue, 15 Jun 2021 20:57:15 +0000
Message-ID: <126991.c861825880@nixpkgs.nixlore.dev>
In-Reply-To: <126991@nixpkgs.nixlore.dev>
References: <126991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126991#issuecomment-861825880
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per @bgamari's comment w.r.t. `libtinfo` SONAME...

`abiVersion = "6"`:
```
❯ objdump -p /nix/store/x8d5mqkmnsw5n27fpw5f0jba3dxixdln-ncurses-6.2/lib/libtinfo.so.6 | rg SONAME
  SONAME               libtinfo.so.6
```
`abiVersion = "5"`:
```
objdump -p /nix/store/z9ipfmywr5z2zlam8zfsfbl376xdg40w-ncurses-6.2-abi5-compat/lib/libtinfo.so.5 | rg SONAME
  SONAME               libtinfo.so.5
```
