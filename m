From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: disable unlock timeout with systemd
Date: Tue, 13 Feb 2024 20:04:28 +0000
Message-ID: <229318.c1942343305@nixpkgs.nixlore.dev>
In-Reply-To: <229318@nixpkgs.nixlore.dev>
References: <229318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229318#issuecomment-1942343305
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this should be set back to the 1m30s default. Failing to get the password isn't a guaranteed emergency mode -- only for filesystems mandatory for boot. I recently rolled out some updates to an unloved box and it rendered the machine unbootable until I got some remote hands on it. It turned out that as a backup target, there were several zfs datasets on this host that were sent encrypted. These were never mounted, but still rendered the machine unbootable.
