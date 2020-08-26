From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oci-seccomp-bpf-hook does not work at runtime
Date: Wed, 26 Aug 2020 06:42:36 +0000
Message-ID: <96111.c680691187@nixpkgs.nixlore.dev>
In-Reply-To: <96111@nixpkgs.nixlore.dev>
References: <96111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96111#issuecomment-680691187
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the `linuxHeaders` package is how they are supposed to be accessed?

It looks like the headers are part of packages like `linuxPackages_latest.kernel.dev`. But the package does not populate any CFLAGS so we would have to assemble them by our own somehow:

```
[nix-shell:~/.dotfiles/nixos]$ ls /nix/store/233b79hfvhsac1nmdwwqqsd8p5nmgyjg-linux-5.7.17-dev/lib/modules/5.7.17/source/include/linux/ | grep nsproxy
nsproxy.h
```
