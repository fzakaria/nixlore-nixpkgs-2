From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd loads graphics driver too late
Date: Sun, 01 Nov 2026 09:44:44 +0000
Message-ID: <202846.c6556284441@nixpkgs.nixlore.dev>
In-Reply-To: <202846@nixpkgs.nixlore.dev>
References: <202846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202846#issuecomment-6556284441
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Setting
> ```nix
> { boot.initrd.systemd.services.systemd-udevd.after = [ "systemd-modules-load.service" ]; }
> ```
> fixes both issues.

for me it only fixes the issue of the font being reset, however the ordering is now different:
1. initrd starts with the default font
2. kernel loads smth, setting the font to Terminus _and_ doing that skipping half a screen thing
3. LUKS prompt appears
4. only later brightness restores (apparently from a file in /var instead of firmware, like the original initrd did)
