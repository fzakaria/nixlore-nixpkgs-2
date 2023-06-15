From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/systemd-initrd-vconsole: fix test and improve reliability
Date: Thu, 15 Jun 2023 10:26:01 +0000
Message-ID: <237840.rc1230793751@nixpkgs.nixlore.dev>
In-Reply-To: <237840.rc1230454361@nixpkgs.nixlore.dev>
References: <237840@nixpkgs.nixlore.dev> <237840.rc1230454361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237840#discussion_r1230793751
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

It turns out `timeout=` does not work at all with `wait_for_console_text` due to a bug. I guess I'll add a commit to fix that to this PR...

I'm trying that though to see if it's any more robust. I think I'm gonna have to disable kernel messages too so that they aren't interleaved with the console shenanigans and cause text to be missed because it got spliced in the middle
