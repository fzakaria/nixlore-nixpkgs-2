From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using systemd in initrd, journald's configuration is not respected
Date: Sun, 06 Aug 2023 23:05:30 +0000
Message-ID: <244892.c1666998711@nixpkgs.nixlore.dev>
In-Reply-To: <244892@nixpkgs.nixlore.dev>
References: <244892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244892#issuecomment-1666998711
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Due to [this line](https://github.com/NixOS/nixpkgs/blob/fee1e24b3bf15c2ff6ac88658323c2815f697a5b/nixos/modules/system/boot/systemd/journald.nix#L99) your Storage=none in your extraConfig is not going to work.

@queeup Actually, it seems to work fine. It relies on not-fully documented behavior, but you can simply add `Storage=none` to `extraConfig` and it will override the `Storage=volatile` that is hardcoded in the NixOS module.

`man 5 journald.conf` says the following:

> See systemd.syntax(7) for a general description of the syntax.

In turn, `man 7 systemd.syntax` says the following:

> Various settings are allowed to be specified more than once, in which case the interpretation depends on the setting.

If you look at the description of this setting, you will see that there is an ambiguity, because there is no mention of whether it is allowed to specify this option more than once or not. And if it were allowed, there is no mention of which value will take precedence, the first value that was specified or the last one.

However, if you try it, you will see that `journald` doesn't complain about this option being specified multiple times and that it will prioritize the last value specified.

This is not too surprising, because it's similar to the behavior that is documented to happen when multiple values are specified in different configuration files, as in this `man 5 journald.conf` quote:

> When multiple files specify the same option, for options which accept just a single value, the entry in the file sorted last takes precedence, (...)

This is what I've been doing for years and it's been working fine for me. However, I understand if you don't feel comfortable relying on undocumented behavior, since it means that a future systemd upgrade may cause this configuration to break without warning.
