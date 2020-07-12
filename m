From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd.service is restarted when activating the system config?
Date: Sun, 12 Jul 2020 19:10:31 +0000
Message-ID: <92764.c657262778@nixpkgs.nixlore.dev>
In-Reply-To: <92764@nixpkgs.nixlore.dev>
References: <92764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92764#issuecomment-657262778
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libvirtd` dies after two minutes of inactivity because it's launched with `--timeout 120`. It's then started again by `switch-to-configuration` because it's a dependency of `multi-user.target` (through `libvirt-guests.service`). I don't see any unintrusive way to fix this.
