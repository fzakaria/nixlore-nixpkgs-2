From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config should not create fileSystems entries for non-legacy ZFS mounts, unless needed by initrd
Date: Wed, 22 Mar 2023 07:59:15 +0000
Message-ID: <219772.c1479062973@nixpkgs.nixlore.dev>
In-Reply-To: <219772@nixpkgs.nixlore.dev>
References: <219772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219772#issuecomment-1479062973
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my experience of maintaining the [Root on ZFS guide](https://openzfs.github.io/openzfs-docs/Getting%20Started/NixOS/Root%20on%20ZFS.html), non-legacy mount points are always problematic and should be avoided if possible.  This especially applies with NixOS, since all system state should be managed in `/etc/nixos` alone.  Maybe we can add this information in the manual.

Note: there is nothing "legacy" about "legacy mount points".  It just refers to the practice of mounting filesystems via /etc/fstab.
