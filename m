From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: simplify building nix store image
Date: Tue, 11 Jul 2023 15:57:09 +0000
Message-ID: <241373.c1631084802@nixpkgs.nixlore.dev>
In-Reply-To: <241373@nixpkgs.nixlore.dev>
References: <241373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241373#issuecomment-1631084802
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Ideally, we'd have an input-addressed caching mechanism that does not rely on derivations. Then we could cache the store image nicely in between invocations (since it is read-only).

That sounds like a massive opportunity for impurity. I wouldn't trust Nix to be reproducible enough while building something once after such a feature would be implemented.



> * How do people usually use `darwin.builder`?

I've reviewed it for the purpose of more easily bootstrapping a linux builder, so users don't have to mess with a custom VM for that. How people use it, or how people should use it is not something I can really answer.




> `darwin.builder`

It's `darwin.linux-builder` now :)


> `virtualisation.directBoot.enable = true;`

I currently use a _custom_ direct boot on a mutable image (for an aarch64-linux hercules-ci-agent that I run on a mac). It has a problem in `nixos-rebuild switch`, probably related to changes to the kernel, although I'm a bit puzzled because NixOS does support that.

```
firewall-start[25615]: iptables: Failed to initialize nft: Protocol not supported
```

Could be a me problem though.
