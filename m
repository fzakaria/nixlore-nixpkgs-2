From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `keyd` only remaps laptop keyboard
Date: Mon, 15 Jan 2024 14:48:34 +0000
Message-ID: <226346.c1892314545@nixpkgs.nixlore.dev>
In-Reply-To: <226346@nixpkgs.nixlore.dev>
References: <226346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226346#issuecomment-1892314545
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dug into this a little bit, and it seems the permissions that are given to the process by systemd only affect devices that were already there by the time the service starts, hence, plugging in a keyboard after it's started will not work.

I tried to fix this using the following `udev` rule:

```
SUBSYSTEM=="input", ACTION=="add", ATTR{name}!="keyd virtual*", RUN+="${pkgs.systemd}/bin/systemctl try-restart keyd.service"
```

This restarts the service when a keyboard is added (if the service was already started… else `try-restart` should no-op), but I can no longer get the actual service working with `DynamicUser=true`! I don't know why, but no matter what I try, `keyd` reports `open uinput: Permission denied`.
