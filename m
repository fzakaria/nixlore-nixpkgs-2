From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/sway: init
Date: Tue, 04 May 2021 14:57:55 +0000
Message-ID: <121437.rc625857150@nixpkgs.nixlore.dev>
In-Reply-To: <121437.rc624736064@nixpkgs.nixlore.dev>
References: <121437@nixpkgs.nixlore.dev> <121437.rc624736064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121437#discussion_r625857150
X-GitHub-Login: primeos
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

I kinda already oveengineered the test so maybe a normal function would make sense but for now I'd like to focus on getting an initial version merged and then we can always improve it later.
