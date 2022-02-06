From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.sway: add swaylock test
Date: Sun, 06 Feb 2022 23:09:42 +0000
Message-ID: <158027.rc800246382@nixpkgs.nixlore.dev>
In-Reply-To: <158027.patch.abcf236f3644@nixpkgs.nixlore.dev>
References: <158027@nixpkgs.nixlore.dev> <158027.patch.abcf236f3644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158027#discussion_r800246382
X-GitHub-Login: asymmetric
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

Does this mean we need to wait 15 minutes (the default timeout) for this to fail?
