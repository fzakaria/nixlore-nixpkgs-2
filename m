From: "jumper149" <jumper149@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-curses doesn't provide `pinentry-curses` in PATH, when installed with nix-env
Date: Wed, 19 Aug 2020 03:13:46 +0000
Message-ID: <95777.c675826269@nixpkgs.nixlore.dev>
In-Reply-To: <95777@nixpkgs.nixlore.dev>
References: <95777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95777#issuecomment-675826269
X-GitHub-Login: jumper149
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the troubles with gpg:

I fixed it (even when using the regular `nixpkgs.pinentry`) by pointing the gpg-agent to the executable:
https://github.com/jumper149/dotfiles/blob/5d37bbced96c3f67ad8eb0e72c3d8327228d728e/.gnupg/gpg-agent.conf#L3

You can add `pinentry-program /home/username/.nix-profile/bin/pinentry` to `~/.gnupg/gpg-agent.conf`
