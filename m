From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Sat, 22 Jul 2023 00:32:43 +0000
Message-ID: <244737.c1646357298@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1646357298
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's very odd. I certainly have `/run/wrappers/bin` on all my systems with systemd-initrd. One thing to note is that we move `postBootCommands` and activation scripts so they run in a chroot during stage 1, rather than running just before systemd in stage 2. The reason for this is so that `systemctl switch-root` can pass systemd state from stage 1 to stage 2, but it requires stage 2 init to be the actual systemd binary instead of a wrapper script like it is without systemd-initrd.

Point being, if you're using activation scripts or `boot.postBootCommands` (which (effectively) includes `powerManagement.powerUpCommands`) to do anything fancy, those may be experiencing slight confusion for running in a chroot? We tried to make it compatible though.
