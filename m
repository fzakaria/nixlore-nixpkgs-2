From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Thu, 06 Jan 2022 21:08:28 +0000
Message-ID: <151902.rc779866300@nixpkgs.nixlore.dev>
In-Reply-To: <151902.rc779631892@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev> <151902.rc779631892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#discussion_r779866300
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
> @@ -66,30 +80,28 @@ import ./make-test-python.nix ({ pkgs, lib, ...} :
> [...]
> -    # TODO: Switch to foot (or add an additional foot test) and use $mod+Return:
> -    # Start a terminal (Alacritty) on workspace 3:
> +    # Start a terminal (foot) on workspace 3:
>      machine.send_key("alt-3")
> -    machine.succeed(
> -        "su - alice -c 'swaymsg exec WINIT_UNIX_BACKEND=wayland DISPLAY=invalid alacritty'"
> -    )
> +    machine.sleep(3)

I was running into issues of the terminal not opening when I didn't have it. Maybe it could be shorter
