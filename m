From: "punkeel" <punkeel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: LLVM 15.0.7 on macOS
Date: Mon, 10 Apr 2023 18:22:37 +0000
Message-ID: <225573.c1502148186@nixpkgs.nixlore.dev>
In-Reply-To: <225573@nixpkgs.nixlore.dev>
References: <225573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225573#issuecomment-1502148186
X-GitHub-Login: punkeel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
~ ❯ nix eval --expr "(import <nixpkgs> {}).lib.version" --impure
"22.11pre387031.a0edeb02ae5"
```
Commit: a0edeb02ae5, which seems ancient.

I added `unstable` today after hitting the LLVM error, looks like I didn't do it properly (aka: I didn't remove `22.11`):
```console
~ ❯ nix-channel --list
stable https://nixos.org/channels/nixpkgs-22.11-darwin # <--- ...
unstable https://nixos.org/channels/nixpkgs-unstable
```
Installing LLVM 15.0.7 worked once I removed the `22.11` channel. 👍  Apologies, user issue.
