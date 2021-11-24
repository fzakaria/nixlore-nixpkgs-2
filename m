From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: add pinContentIDList option
Date: Wed, 24 Nov 2021 18:11:11 +0000
Message-ID: <147050.rc756325058@nixpkgs.nixlore.dev>
In-Reply-To: <147050.rc756045157@nixpkgs.nixlore.dev>
References: <147050@nixpkgs.nixlore.dev> <147050.rc756045157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147050#discussion_r756325058
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -236,7 +242,31 @@ in
> [...]
> +        cidPinList = lib.mkIf
> +          (builtins.isList cfg.pinContentIDList)
> +          (
> +            lib.concatStringsSep
> +              "\n"
> +              (
> +                map
> +                  (x: "ipfs pin add ${x} &")

`ipfs pin add` blocks on a content ID. If you give it a content ID that doesn't exist, nothing is queued, and it will never finish.

For example, if `a` does not exist, but `b` does, `b` will never be downloaded, as it will be blocked. Nothing is queued by the IPFS daemon, unless we fork `ipfs pin add`. This makes sense anyway, because if `a` does come into existence at any point, the command will succeed eventually, since it blocks until the CID exists.

```
ipfs pin add a b
```
If we fork it, everything works as expected. The behavior of `ipfs pin add` is idempotent.
