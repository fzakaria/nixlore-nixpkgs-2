From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't detect UID/GID collisions
Date: Wed, 10 Feb 2021 17:54:18 +0000
Message-ID: <112647.c776897039@nixpkgs.nixlore.dev>
In-Reply-To: <112647@nixpkgs.nixlore.dev>
References: <112647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112647#issuecomment-776897039
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we should make explicitely specifying wether a user is system or normal mandatory (by not providing a default value to the option).

That would be great for Nixpkgs IMO (I assume `isSystemUser` should always be `true` for Nixpkgs modules but since the default is `false` this is currently pretty error-prone). And since `isNormalUser` sets `isSystemUser` to `false` this might not even require that many changes outside of Nixpkgs, at least for normal user configurations (out-of-tree NixOS modules would likely still be impacted).

> NixOS rolls a dice on system service user IDs.

IIRC I once heard that they're assigned incrementally and tracked via `/var/lib/nixos/{uid,gid}-map` but I've never looked into that myself.
**Edit:** See `allocId` in `nixos/modules/config/update-users-groups.pl`.

The other thing that surprised me is that UID clashes are apparently not detected: https://github.com/NixOS/nixpkgs/issues/112640#issuecomment-776648517
Due to `users.mutableUsers` defaulting to `true` this is unfortunately not something that can detect any collision but adding new users outside of the NixOS configuration is likely pretty uncommon (I assume `users.mutableUsers=true` is usually only required for setting and changing passwords securely outside of the NixOS configuration / world-readable Nix store).
**Edit:** Checking for UID collisions at evaluation time should be possible by parsing `users-groups.json`: https://github.com/NixOS/nixpkgs/blob/bc0d605cf19cef46ad2c82b4d2bb931a96b7c275/nixos/modules/config/users-groups.nix#L402 (and ID collisions from `useradd`/`groupadd` could emit a warning/error via during the activation - `nixos/modules/config/update-users-groups.pl` already seems to emit some warnings if necessary).
