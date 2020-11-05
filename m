From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos-help: fixup .desktop file & smaller refactoring
Date: Thu, 05 Nov 2020 11:08:41 +0000
Message-ID: <102916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102916
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is in the spirit of db236e5. It is one more desktop file that should probably not carry the full path reference. This change was once more mailed to me over at https://lists.sr.ht/~andir/nixpkgs-dev.

Since the desktop file no longer carries a reference to the actual implementation I packed both of them together via `symlinkJoin` to ensure that neither one exists without the other.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
- [X] Switched my system to this commit and ensured that I can still call nixos-help before and afterwards.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102916
base-commit: a06d6186b8c54ee064a2fe1c42bdf0c2fb750f58
