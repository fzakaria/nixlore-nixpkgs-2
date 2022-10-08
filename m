From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Sat, 08 Oct 2022 10:52:09 +0000
Message-ID: <194578.c1272291769@nixpkgs.nixlore.dev>
In-Reply-To: <194578@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#issuecomment-1272291769
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've added `qtwayland` to `buildInputs` or do we need a condition here?

Just add it to buildInputs unconditionally.

> Can I just remove obs-websocket plugin from nixpkgs to drop it

Remove the file and replace the entry in plugins/default.nix with a throw: `throw "obs-websocket has been removed: Functionality has been integrated into obs-studio itself."`, so that users know what happened.

In any case, removing plugins is a breaking change and therefore requires an entry in the [release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2211.section.md#backward-incompatibilities-sec-release-2211-incompatibilities).

> -DENABLE_JACK=ON

Should add this to cmakeFlags, `libjack2` is already included in buildInputs, so it makes sense to enable it
