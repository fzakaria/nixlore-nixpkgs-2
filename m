From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/{syncoid,sanoid}: Improve ZFS permission delegation
Date: Thu, 12 Aug 2021 16:07:57 +0000
Message-ID: <131118.c897765528@nixpkgs.nixlore.dev>
In-Reply-To: <131118@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118#issuecomment-897765528
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @misuzu I can reproduce. Using `sudo zfs recv` exits successfully. And after bisecting on the missing `zfs allow` permissions, just adding `change-key` to the list also exits successfully for me :)

Thank you! `zfs receive` really should just say about missing permissions 😔

Maybe `change-key`, `compression` and `mountpoint` permissions should be granted for sanoid/syncoid by default? Or is it better to just make an option for this?
