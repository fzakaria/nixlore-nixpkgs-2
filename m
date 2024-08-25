From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Sun, 25 Aug 2024 21:07:40 +0000
Message-ID: <254405.c2308994062@nixpkgs.nixlore.dev>
In-Reply-To: <254405@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#issuecomment-2308994062
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me, having versions of nixpkgs mismatched with the config is always unexpected behaviour because I expect nixos-rebuild switch to always be a no-op unless I changed something visible to git. It's very easy to e.g. do a channel update and forget to run nixos-rebuild (or it fails) and have it be non obvious this has happened. A workflow where there's only one nixpkgs at play is more intuitive for new users, as evidenced by flake users having channel problems completely vanishing from support rooms after this change.

If I wanted the latest version of something, I would use, pre flakes, `nix-shell -I nixpkgs=channel:nixos-unstable -p blah` or with flakes, `nix shell github:nixos/nixpkgs/nixos-unstable#blah`. My viewpoint is the computer should never do anything under your nose so if you have a command that did something one day and then you go to bed and run it again the next day, it should do the same thing and you should have to ask for something different if that's desired.

Semantically, nixpkgs in the registry and `<nixpkgs>` mean "give me a nixpkgs, don't worry about which one". And there's two logical choices, either latest (modulo caching behaviour!! which makes it more confusing) or the one you have pinned.

Now that being said, the detsys and lix installer (if flakes are on) both set nixpkgs=flake:nixpkgs in NIX_PATH because channels have horrible UX. It also doesn't automatically pin it for you. But this is sensible for UX: "give me some nixpkgs" should mean the same thing across flakes and non flakes and it was confusing it wasn't the case before, regardless of what it's actually pointed to and whether it's pinned or not.

If you don't like it, turn it off. But I would really like to preserve the status quo in which this support problem is *gone* and the average user doesn't have to think about more than one version of nixpkgs.
