From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/sway: init
Date: Sun, 02 May 2021 18:30:02 +0000
Message-ID: <121437.rc624736064@nixpkgs.nixlore.dev>
In-Reply-To: <121437.patch.957b7a476eef@nixpkgs.nixlore.dev>
References: <121437@nixpkgs.nixlore.dev> <121437.patch.957b7a476eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121437#discussion_r624736064
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
> @@ -0,0 +1,71 @@
> [...]
> +        "su - alice -c 'swaymsg exec WINIT_UNIX_BACKEND=wayland DISPLAY=invalid alacritty'"
> +    )
> +    machine.wait_for_text("alice@machine")
> +    machine.send_chars("wayland-info\n")
> +    machine.sleep(5)
> +    machine.screenshot("alacritty_wayland_info")
> +    machine.send_key("alt-shift-q")
> +    machine.wait_until_fails("pgrep alacritty")

This can be done with a `contextmanager`, but I'm not sure if I like that more or less... (see https://github.com/Synthetica9/nixpkgs/commit/c08b017bcce98a9fa01b15f74e5be86f68da15e2)
