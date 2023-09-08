From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Create make-btrfs-fs library to match make-ext4-fs.
Date: Fri, 08 Sep 2023 21:40:28 +0000
Message-ID: <91956.rc1320361967@nixpkgs.nixlore.dev>
In-Reply-To: <91956.patch.fee76f189c53@nixpkgs.nixlore.dev>
References: <91956@nixpkgs.nixlore.dev> <91956.patch.fee76f189c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91956#discussion_r1320361967
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-btrfs-fs.nix b/nixos/lib/make-btrfs-fs.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +      mkdir -p ./files/nix/store
> +      cp ${sdClosureInfo}/registration ./files/nix-path-registration
> +
> +      # Add the closures of the top-level store objects.
> +      for p in $(cat ${sdClosureInfo}/store-paths); do
> +        echo cp -r $p "./files/nix/store"
> +      done

make-ext4-fs now uses
```suggestion
      xargs -I % cp -a --reflink=auto % -t ./files/nix/store/ < ${sdClosureInfo}/store-paths
```
(not tested)
