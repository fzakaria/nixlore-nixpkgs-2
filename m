From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/systemd-initrd-vconsole: fix test and improve reliability
Date: Thu, 15 Jun 2023 10:49:35 +0000
Message-ID: <237840.rc1230818827@nixpkgs.nixlore.dev>
In-Reply-To: <237840.rc1230454361@nixpkgs.nixlore.dev>
References: <237840@nixpkgs.nixlore.dev> <237840.rc1230454361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237840#discussion_r1230818827
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-initrd-vconsole.nix b/nixos/tests/systemd-initrd-vconsole.nix
> @@ -20,10 +20,10 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
> [...]
>      machine.send_console("\n")
> -    machine.wait_for_console_text("Logging in with home")
> +    machine.wait_for_console_text("sh-${pkgs.bash.version}#")
> 
>      # Check keymap
> -    machine.send_console("(printf '%s to receive text: \\n' Ready && read text && echo \"$text\") </dev/tty1\n")
> +    machine.send_console("(sleep 2 && printf '%s to receive text: \\n' Ready && read text && echo \"$text\") </dev/tty1\n")
>      machine.wait_for_console_text("Ready to receive text:")

I took a similar approach to what you had @Mic92 and it let me get rid of the `sh-${pkgs.bash.version}#` check. How's the most recent push look?

Also cc @RaitoBezarius @alyssais from #234513:

I've added a commit to fix the `timeout=` option for `wait_for_console_text` which seemed to not work with `retry` (since it passes in a `last_try` positional argument which `console_matches` does not accept)
