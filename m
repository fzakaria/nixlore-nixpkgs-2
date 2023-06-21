From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.sway: don't use ORC
Date: Wed, 21 Jun 2023 20:41:31 +0000
Message-ID: <238997.rc1237671136@nixpkgs.nixlore.dev>
In-Reply-To: <238997.rc1237554036@nixpkgs.nixlore.dev>
References: <238997@nixpkgs.nixlore.dev> <238997.rc1237554036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238997#discussion_r1237671136
X-GitHub-Login: Synthetica9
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

It doesn't show up in the window list, this was the best thing I could think of.
