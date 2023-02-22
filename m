From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/kubo: unmount on stop
Date: Wed, 22 Feb 2023 00:27:14 +0000
Message-ID: <213816.rc1113703770@nixpkgs.nixlore.dev>
In-Reply-To: <213816.patch.5fb09c9e3a88@nixpkgs.nixlore.dev>
References: <213816@nixpkgs.nixlore.dev> <213816.patch.5fb09c9e3a88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213816#discussion_r1113703770
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kubo.nix b/nixos/tests/kubo.nix
> @@ -50,12 +50,20 @@ import ./make-test-python.nix ({ pkgs, ...} : {
> [...]
>      # Test FUSE mountpoint
> +    # The FUSE mount functionality is broken as of v0.13.0.
> +    # See https://github.com/ipfs/kubo/issues/9044.
> +    # Workaround: using CID Version 1 avoids that.
>      ipfs_hash = fuse.succeed(
> -        "echo fnord3 | ipfs --api /ip4/127.0.0.1/tcp/2324 add --quieter"
> +        "echo fnord3 | ipfs --api /ip4/127.0.0.1/tcp/2324 add --quieter --cid-version=1"
>      )

```suggestion
    ).strip()
```
