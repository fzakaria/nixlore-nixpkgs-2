From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: Nushell configuration
Date: Sun, 11 Jun 2023 23:21:19 +0000
Message-ID: <193880.c1586373962@nixpkgs.nixlore.dev>
In-Reply-To: <193880@nixpkgs.nixlore.dev>
References: <193880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193880#issuecomment-1586373962
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can (and it's, I believe, the only way outside of `chsh` and manually editing `/etc/passwd`) set up per-user shells with `users.users.<name>.shell = pkgs.nushell;` ([description](https://search.nixos.org/options?channel=23.05&show=users.users.%3Cname%3E.shell&from=0&size=50&sort=relevance&type=packages&query=users.users.*.shell)). I tested it and it works perfectly well.

Also I don't think `programs.fish.enable = true;` sets fish as the default interactive shell, merely enables it in the system and allows you to configure its defaults.

Finally, it appears, that even [the developers don't recommend doing that _yet_](https://www.nushell.sh/book/default_shell.html#setting-nu-as-login-shell-linux-bsd-macos) as Nushell is not POSIX-compatible. I believe fish is also not POSIX-compatible and it isn't really a problem, so do as you please, of course  :)

I think this issue can be closed.
