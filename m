From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/toplevel: only pass `kernelParams` if `boot.kernel.enable`
Date: Wed, 02 Aug 2023 12:45:43 +0000
Message-ID: <246775.c1662146262@nixpkgs.nixlore.dev>
In-Reply-To: <246775@nixpkgs.nixlore.dev>
References: <246775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246775#issuecomment-1662146262
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the kernel is only disabled for things like containers, so that checks out.

It would be nice to move the kernel logic to `nixos/modules/system/boot/kernel.nix`. You can use `system.systemBuilderCommands` and `system.systemBuilderArgs` to also move this line over

```nix
        echo -n "$kernelParams" > $out/kernel-params
```

Even better the whole conditional that it's part of would become a `config = mkIf config.boot.kernel.enable {` type of deal if I'm not mistaken.
