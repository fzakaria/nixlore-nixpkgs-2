From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git 2.35.2 breaks nixos-rebuild with flake repo owned by non-root user
Date: Fri, 29 Apr 2022 08:07:28 +0000
Message-ID: <169193.c1113003347@nixpkgs.nixlore.dev>
In-Reply-To: <169193@nixpkgs.nixlore.dev>
References: <169193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169193#issuecomment-1113003347
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A comment for all those who have (like me) hammered `sudo nixos-rebuild switch --use-remote-sudo --flake my/flake.nix` endless times without a result: Remove the `sudo` when using `--use-remote-sudo`.

> Is there a reason not to make `--use-remote-sudo` the default behaviour?

Maybe because this would be confusing with `nix-channels`? After all, `sudo nixos-rebuild` is aware of the channels installed for `root`, and `nixos-rebuild` is aware of the channels installed for the user.
