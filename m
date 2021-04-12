From: "plabadens" <plabadens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: 0.47.04 -> 0.47.05
Date: Mon, 12 Apr 2021 17:09:28 +0000
Message-ID: <114710.c817978930@nixpkgs.nixlore.dev>
In-Reply-To: <114710@nixpkgs.nixlore.dev>
References: <114710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114710#issuecomment-817978930
X-GitHub-Login: plabadens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have to go into PRINT_MODE:TEXT to avoid an SDL initialization failure. I'm running on wayland/sway if that matters.

That's probably because you have `SDL_VIDEODRIVER=wayland` in your environment, and that's a separate issue. The SDL version used by dwarf-fortress is too old to have heard of Wayland. You should be able to use `SDL_VIDEODRIVER=xcb` when launching dwarf-fortress.
