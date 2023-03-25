From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Assert that fish configuration is enabled if any user has fish as their shell
Date: Sat, 25 Mar 2023 11:56:57 +0000
Message-ID: <211603.c1483805209@nixpkgs.nixlore.dev>
In-Reply-To: <211603@nixpkgs.nixlore.dev>
References: <211603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211603#issuecomment-1483805209
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking zsh example:

- System-level: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/zsh/zsh.nix#L168-L300
- Home-level: https://github.com/nix-community/home-manager/blob/master/modules/programs/zsh.nix#L431-L616

I feel like the two options are probably complementary and it seems like "home enabled -> system enabled" ; it's not enough to just pass `pkgs.zsh` to `users.users."gador".shell = pkgs.zsh;` even if it works fine for many reasons at the moment.

@gador So I feel like this is working as intended and reducing previous wrong configurations in that space.

But if you feel like we should enable home-only configuration of shells with only passing the package at the system-level, I am interested in the arguments. It makes sense to me if you don't want to have all the /etc files around and probably some system environment variables modification. But I wonder what happens if you do `sudo -E -u anotheruser -s` in that case and all the stuff related to moving to another user while keeping the same shell.

@farcaller We should probably have a follow-up in form of a release notes to inform users about this change which can be surprised, would you send such a PR when you have time? (if we do agree on the intents regarding the current problem).
