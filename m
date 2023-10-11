From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty-0.30.1/lib/kitty/terminfo: command not found
Date: Wed, 11 Oct 2023 16:26:43 +0000
Message-ID: <260427.c1758064749@nixpkgs.nixlore.dev>
In-Reply-To: <260427@nixpkgs.nixlore.dev>
References: <260427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260427#issuecomment-1758064749
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect you have other modifications in your environment, since you are getting `command not found` not an error about TERM. Furthermore, I reviewed the kitty changes since 0.28.1 and see nothing related to the terminfo files.

The only reproducer I can find is if I pass TERMINFO to doas. I'm not sure if doas actually supports this syntax, but sudo definitely does.

```
─❯ doas TERMINFO=/nix/store/444jzask4nm2i9vgih417mnfwlzzvd9i-kitty-0.30.1/lib/kitty/terminfo ls
doas: TERMINFO=/nix/store/444jzask4nm2i9vgih417mnfwlzzvd9i-kitty-0.30.1/lib/kitty/terminfo: command not found
```

If kitty keyboard shortcuts aren't working after moving from xorg to wayland, I'd suspect the wayland compositor is intercepting them. I use kitty on both without issue.
