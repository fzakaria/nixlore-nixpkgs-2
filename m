From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/{syncoid,sanoid}: Improve ZFS permission delegation
Date: Tue, 10 Aug 2021 11:31:34 +0000
Message-ID: <131118.c895953094@nixpkgs.nixlore.dev>
In-Reply-To: <131118@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118#issuecomment-895953094
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @misuzu I'm thinking this may be some race-condition between syncoid and sanoid, say that you run sanoid as the same user on the target system as syncoid is connecting to. Then that the sanoid service delegates zfs permissions for sanoid to work which then is reverted by the service after sanoid is done. If you, connected to this user to send snapshots there, that user would have extra permissions for a bit of time.

This is something different. I've stored output of `zfs send` to a file, transferred this file to the remote server and tried `zfs receive` on it using unprivileged account and `root`. `zfs receive` doing its thing just fine in both cases, but exits with exit code `1` on unprivileged account. There aren't any error messages even with `-v` option.
