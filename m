From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.sway: add swaylock test
Date: Mon, 07 Feb 2022 19:09:23 +0000
Message-ID: <158027.rc800973828@nixpkgs.nixlore.dev>
In-Reply-To: <158027.rc800246382@nixpkgs.nixlore.dev>
References: <158027@nixpkgs.nixlore.dev> <158027.rc800246382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158027#discussion_r800973828
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
> @@ -121,8 +123,15 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
> [...]
>      machine.screenshot("sway_exit")
>  
> +    swaymsg("exec swaylock")
> +    machine.wait_until_succeeds("pgrep -x swaylock")
> +    machine.sleep(3)
> +    machine.send_chars("${nodes.machine.config.users.users.alice.password}")
> +    machine.send_key("ret")
> +    machine.wait_until_fails("pgrep -x swaylock")

Yes, IIRC the default timeout was something very long like that (not sure why though...).
