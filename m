From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd warns about `unmerged-usr` on NixOS
Date: Tue, 02 Aug 2022 13:28:34 +0000
Message-ID: <184826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184826
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemctl status` started showing `Tainted: unmerged-usr` on NixOS (https://github.com/systemd/systemd/pull/22984), because it thinks NixOS has an unmerged `/usr`, but this concept doesn't apply to NixOS (everything is merged under `/nix/store`, we only keep `/usr/bin/env` and `/bin/sh` for compatibility).

There seem to be plans for "removing support for unmerged-usr" in systemd, so this should probably be addressed, although I'm not sure to what extent this "support" affects NixOS.

## Possible solutions

1. change the NixOS activation script to put both `sh` and `env` in `/usr/bin` and then symlink `/bin` to `/usr/bin`. This is quick and relatively easy to do (migrating existing setups might be a problem), but introduces more "impure" paths than strictly necessary (`/bin/env` and `/usr/bin/sh`).
2. patch systemd in nixpkgs (or just in NixOS?) to remove that flag/check/concept.
3. patch systemd upstream to detect such situations (maybe simply based on os-release?) and not complain.

Pinging people I saw talk about this: @K900 @alyssais @lheckemann

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184826
