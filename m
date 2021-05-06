From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway: Various improvements (package, module, and documentation)
Date: Thu, 06 May 2021 16:42:19 +0000
Message-ID: <121925.rc627596868@nixpkgs.nixlore.dev>
In-Reply-To: <121925.rc627462229@nixpkgs.nixlore.dev>
References: <121925@nixpkgs.nixlore.dev> <121925.rc627462229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121925#discussion_r627596868
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -87,20 +89,35 @@ in {
>        type = with types; listOf package;
>        default = with pkgs; [
>          swaylock swayidle alacritty dmenu
> -        rxvt-unicode # For backward compatibility (old default terminal)

> You could display a warning in the shell itself: `alacritty -e sh -c 'echo WARN; exec $SHELL'`

That looks and sound super hacky to me (haven't tried if it even works or if `exec $SHELL` resets the output).
Users could be very confused by this.
And, while I haven't thought about that yet, launching Alacritty for users that expect rxvt-unicode also sounds wrong.
Anyway, if someone ACKs that I'd be ok with that but to me it doesn't really sound like a good idea (the intentions are good but I feel like I'd be super confused).

> I don't know exactly how you'd make sure the real rxvt-unicode overrides this fake rxvt-unicode.

There's the `lowPrio` function ( `meta.priority`) that should be able to handle that.
