From: "huandzh" <huandzh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: With nix options changes, first substituter is always cache.nixos.org
Date: Mon, 22 May 2023 09:33:40 +0000
Message-ID: <158356.c1556882689@nixpkgs.nixlore.dev>
In-Reply-To: <158356@nixpkgs.nixlore.dev>
References: <158356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158356#issuecomment-1556882689
X-GitHub-Login: huandzh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my particular situation, the default cache "https://cache.nixos.org/" was completely unreachable, yet it continued to be appended to the substituters, causing the nix-* commands to attempt to download and check its priority in vain.

The issue was resolved by using `mkForce` to prevent automatic appending.

```nix
# configuration.nix
{ config, pkgs, lib, ... }:
{
 # ...
 nix.settings.substituters = lib.mkForce [ "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store" ];
 # ...
}
```

I hope the code above can be helpful for someone who has encountered the same problem and reached here through searching.
