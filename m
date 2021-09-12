From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Sun, 12 Sep 2021 11:44:49 +0000
Message-ID: <137512.c917619729@nixpkgs.nixlore.dev>
In-Reply-To: <137512@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#issuecomment-917619729
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this is supposed to be detected automatically by kitty's build system. See https://github.com/kovidgoyal/kitty/pull/2876 and https://github.com/kovidgoyal/kitty/pull/2997. In one of those PRs I added some code to kitty to compile a simple program with the new UserNotifications framework and if it compiles fine, it uses that framework, else the old one. The reason for doing this is that the new API doesn't work on older versions of macOS.
Let's debug this together. I will then create a patch for kitty that should fix this properly.
Clone the kitty repo, then execute `nix-shell --pure`, open `setup.py`, edit `test_compile()` and change the line `stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, stdin=subprocess.PIPE,` to `stdin=subprocess.PIPE,`, then execute `make debug`. See if there are any error messages or warnings.
