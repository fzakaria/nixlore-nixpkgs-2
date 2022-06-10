From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ipfs: Only set ReadWritePaths when hardened
Date: Fri, 10 Jun 2022 19:10:47 +0000
Message-ID: <166340.rc894823783@nixpkgs.nixlore.dev>
In-Reply-To: <166340.patch.664dab95743b@nixpkgs.nixlore.dev>
References: <166340@nixpkgs.nixlore.dev> <166340.patch.664dab95743b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166340#discussion_r894823783
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ipfs.nix b/nixos/tests/ipfs.nix
> @@ -40,5 +48,12 @@ import ./make-test-python.nix ({ pkgs, ...} : {
>      # Test if setting dataDir works properly with the hardened systemd unit
>      machine.succeed("test -e /mnt/ipfs/config")
>      machine.succeed("test ! -e /var/lib/ipfs/")
> +
> +    # Test FUSE mountpoint
> +    ipfs_hash = fuse.succeed(
> +        "echo fnord3 | ipfs --api /ip4/127.0.0.1/tcp/2324 add | awk '{ print $2 }'"

```suggestion
        "echo fnord3 | ipfs --api /ip4/127.0.0.1/tcp/2324 add --quieter"
```
