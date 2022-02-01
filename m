From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `swapDevices` doesn't create a proper swapfile on btrfs
Date: Tue, 01 Feb 2022 03:44:47 +0000
Message-ID: <156829.c1026450154@nixpkgs.nixlore.dev>
In-Reply-To: <156829@nixpkgs.nixlore.dev>
References: <156829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156829#issuecomment-1026450154
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felschr Mounting `/.swap` with `nodatacow` attribute won't work because:

> Most mount options apply to the whole filesystem and only options in the first mounted subvolume will take effect. This is due to lack of implementation and may change in the future. This means that (for example) you can’t set per-subvolume nodatacow, nodatasum, or compress using mount options.[^1]

[^1]: <https://btrfs.readthedocs.io/en/latest/btrfs-man5.html#mount-options>
