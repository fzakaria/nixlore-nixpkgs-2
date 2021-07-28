From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: fix invalid node names detection
Date: Wed, 28 Jul 2021 20:19:29 +0000
Message-ID: <131754.rc678623678@nixpkgs.nixlore.dev>
In-Reply-To: <131754.rc678615715@nixpkgs.nixlore.dev>
References: <131754@nixpkgs.nixlore.dev> <131754.rc678615715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131754#discussion_r678623678
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -132,7 +132,7 @@ rec {
>  
>        invalidNodeNames = lib.filter
>          (node: builtins.match "^[A-z_]([A-z0-9_]+)?$" node == null)
> -        (builtins.attrNames nodes);

At first I thought that, too. But then I realized it's even worse: the testing framework effectively forbids using RFC1035 host names that contain a "`-`", as they would then be invalid python identifiers.

The situation is dire, but this is "fix" at least is explicit about it in a warning. I hope the following pointers make it easier to peak through the "chaos" (I'm currently in a slow sprint of cleaning this up a bit together with tfc).

- [the python identiers](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/test-driver/test-driver.py#L1003)
- [machine creation](https://github.com/NixOS/nixpkgs/blob/d54f3bba7c2153a879753c733f641c85956095f7/nixos/lib/test-driver/test-driver.py#L999)
- [machine name inferrence from the script name](https://github.com/NixOS/nixpkgs/blob/d54f3bba7c2153a879753c733f641c85956095f7/nixos/lib/test-driver/test-driver.py#L255-L259)
- [the script name](https://github.com/NixOS/nixpkgs/blob/d54f3bba7c2153a879753c733f641c85956095f7/nixos/modules/virtualisation/qemu-vm.nix#L730) using `config.system.name` from which the hostname is inferred

This needs independent cleanup and I don't think it's tolerable to barring hostnames from using `-` if they want to enjoy testing, so I think we need to find a different solution.

I'll take that into special account during my cleanup.

Meanwhile, this "fix" restores the intention of `invalidNodeNames`, which is to display [an "appropriate" warning](https://github.com/NixOS/nixpkgs/pull/131754/files/dbafcfca4feda411465e73921c6c43e67a60f194#diff-5a29ec6213b49ef913e30a98f2813c297d5c4bc87a0a02797f795e759af24b6cR144-R150).
