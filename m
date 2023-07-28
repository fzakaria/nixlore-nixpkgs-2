From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use `~/.xsession` unless some other session type is explicitly enabled in `configuration.nix`
Date: Fri, 28 Jul 2023 20:11:38 +0000
Message-ID: <177555.c1656272092@nixpkgs.nixlore.dev>
In-Reply-To: <177555@nixpkgs.nixlore.dev>
References: <177555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177555#issuecomment-1656272092
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it seems that `~/.xsession` will be run in the wrapper:

https://github.com/NixOS/nixpkgs/blob/66ce081fafa2dca0038006ec7c6482d7a11d13d8/nixos/modules/services/x11/display-managers/default.nix#L119-L122

Before the actual session defined by `displayManager.session` is run:

https://github.com/NixOS/nixpkgs/blob/66ce081fafa2dca0038006ec7c6482d7a11d13d8/nixos/modules/services/x11/display-managers/default.nix#L124-L126

So if you're using your `~/.xsession` to start your window manager or something, the actual session file will never be run, only the wrapper will.

Which is why you have issues like `gnome-keyring` not working: https://github.com/NixOS/nixpkgs/issues/174099#issuecomment-1201697954

It's because the actual session file containing the lines responsible for running the dbus command was never actually run:

https://github.com/NixOS/nixpkgs/blob/5150e29817fac10811f1084549209af9de5ef762/nixos/modules/services/x11/display-managers/default.nix#L471-L473

What a mess, I wish there's a cleaner approach to this.
