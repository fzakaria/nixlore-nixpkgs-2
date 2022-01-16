From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Sun, 16 Jan 2022 14:34:11 +0000
Message-ID: <151902.c1013887127@nixpkgs.nixlore.dev>
In-Reply-To: <151902@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#issuecomment-1013887127
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we already noticed and discussed it here (s. above). Chromium in Nixpkgs is also patched since today (https://github.com/NixOS/nixpkgs/pull/155203).

> +1, the name nixos-unstable is misleading, unfortunately. However, in this case I'm not sure yet how to proceed. One possibility would be to add sway_1_6 and sway_1_7 and start with sway = sway_1_6 if necessary.

In the meantime I thought a bit more about this. I'm now for defaulting Sway to version 1.7. This isn't a Sway/wlroots bug, Chromium is now patched, and Electron apps would have to be used via XWayland in the meantime (IMO this is fair since Ozone/Wayland is still in alpha (or beta?)). It's certainly not ideal but IMO by far not enough to hold the update back.

If deemed necessary we could add a `programs.sway.package` option. Any opinions on this? Or maybe someone has a better idea?
