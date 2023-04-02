From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Sun, 02 Apr 2023 13:37:32 +0000
Message-ID: <216737.rc1155313802@nixpkgs.nixlore.dev>
In-Reply-To: <216737.rc1155312754@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev> <216737.rc1155312754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#discussion_r1155313802
X-GitHub-Login: bobby285271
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

(Commits used for testing: https://github.com/bobby285271/nixpkgs/commits/budgie-mutter-44, there is an unrelated fprintd test [failure](https://gitlab.freedesktop.org/libfprint/fprintd/-/issues/151) you want to ignore when testing).
