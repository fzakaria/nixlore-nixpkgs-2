From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: prefix PATH of fuse
Date: Thu, 05 Jan 2023 02:57:22 +0000
Message-ID: <164894.c1371721162@nixpkgs.nixlore.dev>
In-Reply-To: <164894@nixpkgs.nixlore.dev>
References: <164894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164894#issuecomment-1371721162
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the PATH suffix is only used when `/run/wrappers` is not accessible, but the process has root permission to mount/umount, yes? Then `rclone` needs `fusermount` in the first place, rather than calling `mount(2)` directly? IIRC, the existence of `fusermount` (as an SUID binary) is to enable non-root users to mount/umount FUSE.
