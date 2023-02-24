From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latte-dock clicking on items does nothing
Date: Fri, 24 Feb 2023 13:23:34 +0000
Message-ID: <212828.c1443678583@nixpkgs.nixlore.dev>
In-Reply-To: <212828@nixpkgs.nixlore.dev>
References: <212828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212828#issuecomment-1443678583
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS Unstable (0663b90f545) with KDE and Radeon graphics.

Ok, this seems like a plasma bug, though very weird. Can you provide a stack trace?

Here's the short instruction:
* Install gdb in your system
* cp `which plasmashell` .
* chmod u+w ./plasmashell
* open plasmashell in your text editor, scroll to the last line, add gdb into it so that it looks like this: `exec -a "$0" gdb "/nix/store/ci427rkxhdv3hhdbczlrqyh3j7gs793n-plasma-workspace-5.27.0/bin/.plasmashell-wrapped"  "$@" ` (the hash might be different)
* run `./plasmashell`
* You'll be presented with the gdb repl. Run commands `set args -v` and `run`. If you get a segfault, run `bt`.

Copy the stack trace and paste it here. Also, having your VM configuration.nix would help.
