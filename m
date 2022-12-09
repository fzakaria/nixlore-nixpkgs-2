From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] sapling: a few tweaks
Date: Fri, 09 Dec 2022 15:56:18 +0000
Message-ID: <205320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205320
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

A couple of minor changes; notably it seems `sl web` broke somehow in the mean time, so I slightly tweaked the copying of `edenscm-isl` in `postFixup`.

This also adds a fixed path to `nodejs` in the resulting `sl web` binary, so that it can always work for a user OOTB. It is optional, and on by default, and we can reverse this as well if we think it should be off by default or renamed (e.g. git has `git` as well as `gitAndTools`). The hope is to keep `nodejs` out of the closure so that we can write a `fetchSapling` path down the line more easily, for instance.

I also added some comments.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/205320
base-commit: 8a6e68434cbfa8f85d7edb15942ffec0c32f2d05
