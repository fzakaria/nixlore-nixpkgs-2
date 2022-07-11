From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: better check that withPerl=false prevents perl reference
Date: Mon, 11 Jul 2022 05:48:43 +0000
Message-ID: <156776.c1179992222@nixpkgs.nixlore.dev>
In-Reply-To: <156776@nixpkgs.nixlore.dev>
References: <156776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156776#issuecomment-1179992222
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change breaks native compilation of openssl, since in the case of withPerl and native compilation, it will still have the buildPackages.perl path in the result as that is the same as `perl`:

```
dev/nixpkgs - [604c9732c75●] » nix build --print-out-paths .#perl
warning: Git tree '/home/jade/dev/nixpkgs' is dirty
/nix/store/76a9zh8vvgcm4szrwvgvg0bfpnj23p7p-perl-5.34.1-man
/nix/store/6qkn235ap89fpq0w1nr7x2ipf5a0f9cy-perl-5.34.1
dev/nixpkgs - [604c9732c75●] » nix build --print-out-paths .#buildPackages.perl
warning: Git tree '/home/jade/dev/nixpkgs' is dirty
/nix/store/76a9zh8vvgcm4szrwvgvg0bfpnj23p7p-perl-5.34.1-man
/nix/store/6qkn235ap89fpq0w1nr7x2ipf5a0f9cy-perl-5.34.1
```

The question this brings up is whether we should set withPerl to false always to avoid causing unnecessary closure size in native-built docker containers for instance. One potential unfortunate ramification of this is that on not nix-darwin/nixos systems, `/usr/bin/env perl` is probably someone else's perl. Is this catastrophic? Probably not; I don't think that script does anything terribly advanced anyway.
