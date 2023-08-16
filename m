From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use Globally Defined Python Environment While Inside Qtile
Date: Wed, 16 Aug 2023 15:34:16 +0000
Message-ID: <186243.c1680838475@nixpkgs.nixlore.dev>
In-Reply-To: <186243@nixpkgs.nixlore.dev>
References: <186243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186243#issuecomment-1680838475
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it seems to be a widespread problem, if you look especially at the comments in the other issues.

Whether it's actually a problem depends, as it's just normal behaviour for child processes to inherit `$PATH` from their parent. But in this case, where Qtile is wrapped inside a separate Python environment, that means that Python occurs earlier in `$PATH` than the system Python.

I think you have a few options to explore:

- Make your terminal emulator clean up your PATH like in https://github.com/NixOS/nixpkgs/issues/171972#issuecomment-1517324462 , although this probably doesn't work if you use something like VScode
- Install the nonwrapped Qtile python package globally: add `qtile` and its dependencies to your `my-python-packages`, then remove `services.xserver.windowManager.qtile` and make your own session start script using `services.xserver.windowManager.session` ([example here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/window-managers/qtile.nix#L54C5-L54C43))
- Add the system Python's `site-packages` directory to your `$PYTHONPATH` from something like `.bashrc`
- Use something like Poetry so you can easily work with virtual environments instead of your system Python
- Use `su - <youruser>` to get a shell with clean `$PATH` before using Python
