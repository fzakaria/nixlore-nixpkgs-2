From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd doesn't restore backlight levels
Date: Tue, 21 Jun 2022 01:21:28 +0000
Message-ID: <178345.c1161040556@nixpkgs.nixlore.dev>
In-Reply-To: <178345@nixpkgs.nixlore.dev>
References: <178345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178345#issuecomment-1161040556
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably need  `amdgpu` in `boot.initrd.availableKernelModules` for this to work. That may inflate your initramfs by quite a bit. I'm also not sure if/how systemd passes this state into the initramfs though, so this may fundamentally not work?
