From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot join in any display/desktop manager
Date: Thu, 04 Aug 2022 13:00:37 +0000
Message-ID: <185051.c1205224437@nixpkgs.nixlore.dev>
In-Reply-To: <185051@nixpkgs.nixlore.dev>
References: <185051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185051#issuecomment-1205224437
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it looks that the display manager is running. Maybe, it's running on another console. Try switching consoles by pressing various `Alt-Fx` keys. If it doesn't help, I'd recommend trying different display manager.

It might also be caused by your graphics card and its drivers/firmware. To confirm that, it would help to see a full boot log, e.g. the output of `journalctl -b`.

To help with debugging this problem, I'd recommend to add `services.openssh.enable = true;` to your config and use SSH to access your computer from another one. This will make it easier to post the needed information here (`nix-info`, `journalctl`).
