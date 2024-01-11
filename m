From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: config is seemingly garbage-collected
Date: Thu, 11 Jan 2024 16:46:46 +0000
Message-ID: <169733.c1887560101@nixpkgs.nixlore.dev>
In-Reply-To: <169733@nixpkgs.nixlore.dev>
References: <169733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169733#issuecomment-1887560101
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Best guess is that it was updated but somehow didn't run with the new one?

Yes: the reference to `override.config.php` in the string-context from `nextcloud-setup.service` ensures that it doesn't get garbage collected. And the symlink being created by your current nextcloud-setup confirms that.

Normally, that shouldn't happen: any chance you have logs left that are old enough?

To give you a few pointers: with `journalctl -t nixos` you should be able to see when which config got deployed. Then, with `journalctl -t systemd` & `journalctl -u nextcloud-setup` you should be able to see when/if `nextcloud-setup` got invoked and whether it failed. That would be very helpful to rule out an issue with `nextcloud-setup` and `switch-to-configuration.pl` (the script that does all the starting/restarting/stopping of units after a `nixos-rebuild switch`).

My theory is that `nextcloud-setup` failed too early and thus the new config was activated, but the active system config didn't reference your `override.config.php` anymore (there's quite a bunch of shell code before the symlink is created/updated).

I'm wondering if the nicer solution would be using tmpfiles. These are refreshed on each activation and on a reboot and not as part of a service that may or may not be restarted. Not sure when I'll get to it, but I'll probably file a patch soonish.
