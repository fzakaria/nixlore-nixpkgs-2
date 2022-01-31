From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Mon, 31 Jan 2022 19:54:44 +0000
Message-ID: <147557.c1026150764@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#issuecomment-1026150764
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens Ugh, sorry for all the noise, it might just be `chromium`. In https://github.com/NixOS/nixpkgs/pull/147557#discussion_r796012491 I noticed something I had missed before, and went back to check, and `chromium` is *the only* one that uses `buildCommand`, which could explain why it needs double-escaping.

(Frankly the entire `buildCommand` could probably be wrapped in a single `escapeShellArg` to make it equivalent to `installPhase` in other packages)

**EDIT**: wait, it's doing `eval makeWrapper` while other scripts are doing `makeWrapper`?
Is it not `buildCommand` vs `installCommand` but rather an unnecessary(?) `eval`??
