From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman oci-containers won't start on ZFS
Date: Thu, 08 Dec 2022 21:38:45 +0000
Message-ID: <145261.c1343403029@nixpkgs.nixlore.dev>
In-Reply-To: <145261@nixpkgs.nixlore.dev>
References: <145261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145261#issuecomment-1343403029
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this problem recently running rootless podman with zfs.
I resolved it by configuring mount_program in `~/.config/containers/storage.conf`:

```toml
[storage]
driver = "overlay"

[storage.options.overlay]
mount_program = "${pkgs.fuse-overlayfs}/bin/fuse-overlayfs"
```

Oddly enough, I did not have this issue at all on a similarly configured (but slightly behind) machine, so I am not entirely sure what causes this issue.
