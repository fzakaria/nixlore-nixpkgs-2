From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/kubo: unmount on stop
Date: Wed, 22 Feb 2023 00:28:12 +0000
Message-ID: <213816.rc1113704229@nixpkgs.nixlore.dev>
In-Reply-To: <213816.patch.5fb09c9e3a88@nixpkgs.nixlore.dev>
References: <213816@nixpkgs.nixlore.dev> <213816.patch.5fb09c9e3a88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213816#discussion_r1113704229
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kubo.nix b/nixos/tests/kubo.nix
> @@ -50,12 +50,20 @@ import ./make-test-python.nix ({ pkgs, ...} : {
> [...]
> +    fuse.succeed(f"cat /ipfs/{ipfs_hash.strip()} | grep fnord3")
> +
> +    # Force Kubo to crash and wait for it to restart
> +    # Tests the unmounting of /ipns and /ipfs
> +    fuse.systemctl("kill --signal=SIGKILL ipfs.service")
> +    fuse.wait_for_unit("ipfs.service", timeout = 30)
> +
> +    fuse.succeed(f"cat /ipfs/{ipfs_hash.strip()} | grep fnord3")

```suggestion
    fuse.succeed(f"cat /ipfs/{ipfs_hash} | grep fnord3")
```
