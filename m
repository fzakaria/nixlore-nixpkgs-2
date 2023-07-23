From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox gets wrong timezone on NixOS
Date: Sun, 23 Jul 2023 04:38:44 +0000
Message-ID: <238025.c1646744451@nixpkgs.nixlore.dev>
In-Reply-To: <238025@nixpkgs.nixlore.dev>
References: <238025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238025#issuecomment-1646744451
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it is a sandbox issue, would not using `security.sandbox.content.read_path_whitelist` in `about:config` be a workaround to this? I cannot reproduce the issue for some reason to test.

setting `security.sandbox.content.read_path_whitelist` to `/etc/localtime,/etc/static/zoneinfo,/etc/static/zoneinfo/,/etc/zoneinfo,/etc/zoneinfo/,/nix/store/jhgh02lyizd1kyl71brvc01ygsmgi40a-tzdata-2023c/share/zoneinfo/,/nix/store/jhgh02lyizd1kyl71brvc01ygsmgi40a-tzdata-2023c/share/zoneinfo,/nix/store/9sv16r56wlhx39ms050ksi2axc1i5zn2-etc/etc,/nix/store/9sv16r56wlhx39ms050ksi2axc1i5zn2-etc/etc/` (basically, every single path that should be relevant) still shows the wrong timezone on https://webbrowsertools.com/timezone/
