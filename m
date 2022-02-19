From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: remove dependency on wireguard-go
Date: Sat, 19 Feb 2022 22:31:39 +0000
Message-ID: <160951.c1046116529@nixpkgs.nixlore.dev>
In-Reply-To: <160951@nixpkgs.nixlore.dev>
References: <160951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160951#issuecomment-1046116529
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I submitted this patch mainly because of the golang part.  Golang drags in a huge pile of stuff and does not build on a platform (mips64el-gnuabin32) that I am porting nixpkgs to.

The `systemdSupport` part is not a big deal for me; if you feel really strongly about this I can revert that part of the patch.  But it seemed really weird that nixpkgs has a well-established attr `systemdSupport`, yet instead of passing that through to wireguard's build process we are instead unconditionally clobbering it to `yes`.

But this is not a religious issue for me since it is an outlier case where the package has an option for systemd support that doesn't actually create a systemd dependency.  I am in the process of submitting several other patches for cases where it does affect the dependency tree.  This one is an outlier.
