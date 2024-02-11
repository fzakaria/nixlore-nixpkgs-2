From: "thenbe" <thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cage: hangs on startup
Date: Sun, 11 Feb 2024 11:02:21 +0000
Message-ID: <229235.c1937573683@nixpkgs.nixlore.dev>
In-Reply-To: <229235@nixpkgs.nixlore.dev>
References: <229235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229235#issuecomment-1937573683
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I would generally prefer to not duplicate this sort of information by copying it manually from cage's [docs](https://github.com/cage-kiosk/cage/wiki/Troubleshooting#cage-does-not-start-without-any-input-devices) into nixpkgs, I have to agree with you on this one. This issue, the one resolved by `WLR_LIBINPUT_NO_DEVICES = "1"`, happens during the startup sequence and [fails](https://github.com/cage-kiosk/cage/issues/84#issuecomment-842061934) to produce useful logs when it occurs which makes it difficult to deduce that cage even is the issue. As a result, some users will inevitably waste time debugging other parts of their nixOS config.

I realize now, after git blaming that line, this was foreseen and [accounted for](https://github.com/NixOS/nixpkgs/pull/234652) by a previous contributor. I think it'd make sense to copy the message from that [commit](https://github.com/thenbe/nixpkgs/commit/db17d622844efaeeb35ffefbaabd205c21b09c59) into the [description](https://github.com/thenbe/nixpkgs/blob/db17d622844efaeeb35ffefbaabd205c21b09c59/nixos/modules/services/wayland/cage.nix#L32C5-L32C16) field to increase its visibility.
