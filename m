From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.xfce4-power-manager: use fixed path for helpers
Date: Wed, 26 Jul 2023 16:44:52 +0000
Message-ID: <245447.c1652165452@nixpkgs.nixlore.dev>
In-Reply-To: <245447@nixpkgs.nixlore.dev>
References: <245447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245447#issuecomment-1652165452
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I saw your screenshots in https://github.com/thoughtfull-systems/nixfiles/issues/45 (which is linked in #77485) so I believe the issue is there, though it might take me a while to actually review and merge :bow:

Edit: Also reproduced myself, haven't use `nixos-rebuild switch` for a while :-) 

Edit 2: Tested a rebuild + switch with this change, also tested the helper `pkexec xfpm-power-backlight-helper --set-brightness 30000` and `pkexec xfce4-pm-helper --suspend`, when calling the latter I got `Failed to execute child process ?/usr/sbin/pm-suspend?` but according to [these lines](https://github.com/xfce-mirror/xfce4-power-manager/blob/3a3bc2197194ee9be9abada744565aead0693097/src/xfpm-power.c#L325), this helper should not be needed, I decided I don't care then :woman_shrugging: 

Edit 3: Grepped `SBINDIR`, `xfpm-power-backlight-helper` and `xfce4-pm-helper`, I noticed [this line](https://github.com/xfce-mirror/xfce4-power-manager/blob/3a3bc2197194ee9be9abada744565aead0693097/src/Makefile.am#L48) but it doesn't look like it is used anywhere. Also grepped `g_dbus_proxy_call`, I think we will have to do this.

> A similar approach is taken with gnome's `gsd-backlight-helper`.

I have the impression that the GSD's patch is later dropped in https://github.com/NixOS/nixpkgs/commit/c7cf166533f26a0aca9ce2a68c326af65b1cbb5d with the introduction of https://github.com/GNOME/gnome-settings-daemon/commit/cd051e6c7ccfb7e7b0ec440409c559b2e51284e8, probably this is not done in Xfce :thinking: 



---

And I actually have 2 small nits, do you mind adding a short comment (a link to https://github.com/NixOS/nixpkgs/issues/77485 or #245447 should be enough) to document the substitution & prefix the commit message with `xfce.xfce4-power-manager` so ofborg can build the change?
