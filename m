From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/systemd-initrd-vconsole: fix test and improve reliability
Date: Thu, 15 Jun 2023 18:58:27 +0000
Message-ID: <237840.rc1231425059@nixpkgs.nixlore.dev>
In-Reply-To: <237840.rc1230454361@nixpkgs.nixlore.dev>
References: <237840@nixpkgs.nixlore.dev> <237840.rc1230454361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237840#discussion_r1231425059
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

Oops I just realized it would need the follow-up PR #234607 too for backport. This probably would have been better as a manual backport...

I'll just push the follow-up to the backport branch for the other PR too (sorry for making a mess -- clicked buttons to add labels before I thought too much about it)
