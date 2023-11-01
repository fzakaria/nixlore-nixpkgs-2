From: "aither64" <aither64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to set up credentials: Protocol error with systemd 254
Date: Wed, 01 Nov 2023 14:52:48 +0000
Message-ID: <258371.c1789097447@nixpkgs.nixlore.dev>
In-Reply-To: <258371@nixpkgs.nixlore.dev>
References: <258371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258371#issuecomment-1789097447
X-GitHub-Login: aither64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is caused by AppArmor profile on vpsAdminOS denying mount of ramfs and then remount of /dev/shm. The denials can be seen in kernel logs on the host system. I haven't been able to fix the profile so far, I don't see what I'm missing. Anyways, vpsAdminOS is transitioning away from AppArmor in any case. Should anyone else encounter it on vpsFree.cz VPS, we can migrate the VPS to a node that is already without AppArmor. It's not possible to disable it at runtime and it can be a while until all nodes are rebooted.

@jtojnar, please feel free to ping me or @snajpa when you find issues related to vpsAdminOS.
