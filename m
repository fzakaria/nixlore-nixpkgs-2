From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 9.31.0 -> 10.12.0
Date: Thu, 30 Mar 2023 23:56:04 +0000
Message-ID: <222113.c1491107033@nixpkgs.nixlore.dev>
In-Reply-To: <222113@nixpkgs.nixlore.dev>
References: <222113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222113#issuecomment-1491107033
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. `postman` as a part of its initialization starts `chrome_crashpad_launcher` which didn't have `patchelf` applied to it so the linker was pointing to
```bash
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#postman && file ./result/share/postman/chrome_crashpad_handler 
./result/share/postman/chrome_crashpad_handler: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 3.2.0, BuildID[sha1]=10673ac1910d11465f65e039f32033ac9871289d, not stripped
```

I pushed #223988 to fix this:
```bash
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:johnrichardrinehart/nixpkgs/johnrichardrinehart/fix-postman-linker#postman && file ./result/share/postman/chrome_crashpad_handler
warning: 'https://johnos.cachix.org' does not appear to be a binary cache
./result/share/postman/chrome_crashpad_handler: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/ld-linux-x86-64.so.2, for GNU/Linux 3.2.0, BuildID[sha1]=10673ac1910d11465f65e039f32033ac9871289d, not stripped
```
It launches fine for me, now.
