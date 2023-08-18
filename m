From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goxlr-utility: init at 0.12.6 (fixes #243701)
Date: Fri, 18 Aug 2023 17:12:41 +0000
Message-ID: <249860.c1684205337@nixpkgs.nixlore.dev>
In-Reply-To: <249860@nixpkgs.nixlore.dev>
References: <249860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249860#issuecomment-1684205337
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I guess an option would be to use `mkIf config.xdg.autostart.enable` instead of enabling autostart on the module side. There are couple points though:
- This would allow dropping autostart from the options, making it only `enable`, which I do like.
- That would likely cause all users to have to check the module to understand that `xdg.autostart.enable` must be set for the service to actually start, making it a bit annoying.
- XDG autostart seems to be quite rarely used. It's used here due to request by the software developer, but on nixpkgs it's much more common for systemd units to be used. I do like the idea of having the possibility of adding systemd support later, and allowing them to disable XDG autostart even in cases where they have it otherwise enabled.

But then again doing the mentioned solution would make the module quite clean and avoids enabling other modules.
