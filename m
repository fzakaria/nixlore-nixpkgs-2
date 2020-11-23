From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: fix darwin -> linux cross compilation
Date: Mon, 23 Nov 2020 02:17:18 +0000
Message-ID: <103517.c731894307@nixpkgs.nixlore.dev>
In-Reply-To: <103517@nixpkgs.nixlore.dev>
References: <103517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103517#issuecomment-731894307
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to cross-compile from darwin to gnu64 using this PR.

```
$ helloCross="$(nix-build . --arg crossSystem '(import ./. {}).lib.systems.examples.gnu64' -A hello)"
$ nix-copy-closure --to nix-linuxkit "$helloCross"
$ ssh nix-linuxkit "$helloCross/bin/hello"
Hello, world!
```
