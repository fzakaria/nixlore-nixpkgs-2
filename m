From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Mon, 03 Apr 2023 01:01:38 +0000
Message-ID: <216737.rc1155409047@nixpkgs.nixlore.dev>
In-Reply-To: <216737.rc1155312754@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev> <216737.rc1155312754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#discussion_r1155409047
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/budgie.nix b/nixos/tests/budgie.nix
> @@ -0,0 +1,51 @@
> [...]
> +          machine.succeed("xauth merge ${user.home}/.Xauthority")
> +
> +      with subtest("Check that logging in has given the user ownership of devices"):
> +          machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
> +
> +      with subtest("Check if Budgie session components actually start"):
> +          machine.wait_until_succeeds("pgrep budgie-wm")
> +          machine.wait_for_window("budgie-wm")

I switched from checking for `budgie-wm` to checking for `budgie-daemon`.
