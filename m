From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourceInputCompletionHook: init
Date: Wed, 18 May 2022 19:16:25 +0000
Message-ID: <104225.c1130410661@nixpkgs.nixlore.dev>
In-Reply-To: <104225@nixpkgs.nixlore.dev>
References: <104225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104225#issuecomment-1130410661
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing and lazy solution already works for bash and fish. We can do

```nix
let pkgs = import ~/nixpkgs {}; in
pkgs.mkShell {
  packages = [ pkgs.hci pkgs.fish pkgs.zsh ];
}
```

and then `nix-shell`, use bash or invoke `fish` and voilà.

Zsh doesn't seem to work, but that could be for any reason, considering how sensitive scripts tend to be to their broader environment. I'm not a zsh user, so that doesn't help either.

I think the goal should be to get this to work in zsh, without introducing a worse architecture just for one shell.
