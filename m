From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/initrd: follow init param symlinks
Date: Fri, 09 Feb 2024 17:08:03 +0000
Message-ID: <209964.c1936286112@nixpkgs.nixlore.dev>
In-Reply-To: <209964@nixpkgs.nixlore.dev>
References: <209964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209964#issuecomment-1936286112
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the `coreutils` in use by initrd should exist in `/sysroot`, right? So just use the one that's already on PATH, expecting it to exist in `/sysroot` post-chroot?

I guess it's *technically* possible that the coreutils in initrd has been overriden or something like such that it isn't part of the system generation's runtime dependencies, but that seems like it isn't worth working around.
