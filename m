From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty-0.30.1/lib/kitty/terminfo: command not found
Date: Wed, 11 Oct 2023 17:56:05 +0000
Message-ID: <260427.c1758197272@nixpkgs.nixlore.dev>
In-Reply-To: <260427@nixpkgs.nixlore.dev>
References: <260427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260427#issuecomment-1758197272
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, thank you for looking into it! 

I just found the reason for this, with version 0.30.1 kitty introduced 

```Shell integration: Automatically alias sudo to make the kitty terminfo files available in the sudo environment. Can be turned off via [shell_integration](https://sw.kovidgoyal.net/kitty/conf/#opt-kitty.shell_integration)```

That's why my wrapper for sudo/doas didn't work anymore.

> If kitty keyboard shortcuts aren't working after moving from xorg to wayland, I'd suspect the wayland compositor is intercepting them. I use kitty on both without issue.

I just found the error, it was my mistake. I had `kitty -1 --class kitty_hx sh -c hx` as a shortcut in X11 and transposed it to `kitty -1 --class kitty_hx -c sh hx` in wayland and didn't realize why it showed strange behaviour when using this shortcut. I now got rid of the `-c` altogether. 

As both things overlapped, i was confused and wasn't sure where the problems stemmed from.
