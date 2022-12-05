From: "mmarx" <mmarx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Won't boot when root on raid0 with `boot.initrd.systemd=true`
Date: Mon, 05 Dec 2022 00:31:16 +0000
Message-ID: <199551.c1336571521@nixpkgs.nixlore.dev>
In-Reply-To: <199551@nixpkgs.nixlore.dev>
References: <199551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199551#issuecomment-1336571521
X-GitHub-Login: mmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, it seems the `/dev/disk/by-uuid/…` labels are not yet available in the initrd (although they are there once the system has booted) in 22.11 (they were in 22.05). My current workaround is using the `/dev/disk/by-id/md-name-…` links, which are already present in the initrd.
