From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.sway: don't use ORC
Date: Wed, 21 Jun 2023 19:15:49 +0000
Message-ID: <238997.rc1237554036@nixpkgs.nixlore.dev>
In-Reply-To: <238997.patch.5bd226bfd912@nixpkgs.nixlore.dev>
References: <238997@nixpkgs.nixlore.dev> <238997.patch.5bd226bfd912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238997#discussion_r1237554036
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
> @@ -117,16 +158,24 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
> [...]
>      # Test swaynag:
> +    def get_height():
> +        return [node['rect']['height'] for node in walk(swaymsg(type="get_tree")) if node['focused']][0]
> +
> +    before = get_height()
>      machine.send_key("alt-shift-e")
> -    machine.wait_for_text("You pressed the exit shortcut.")
> +    retry(lambda _: get_height() < before)

It's fine but a bit of a weird test. Would seem better if we could use `wait_for_window` but I haven't tested if and how it gets listed there.
