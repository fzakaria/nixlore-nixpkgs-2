From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: .profile (and .xprofile) sourced twice by display manager
Date: Sat, 27 Aug 2022 23:12:04 +0000
Message-ID: <188545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188545
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Today

I see my `~/.profile` getting sourced twice by lightdm when I log in. I dug into why, and I believe this is a problem with all display managers under NixOS. Here's what's going on:

- We configure lightdm with a `session-wrapper` here: https://github.com/NixOS/nixpkgs/blob/13bb5ff4027bb148754fd1cfdf2a5653d7f77101/nixos/modules/services/x11/display-managers/lightdm.nix#L48
- That's this `xsessionWrapper` here: https://github.com/NixOS/nixpkgs/blob/2d92f70c3224497d04427b333cc17072a5d83a03/nixos/modules/services/x11/display-managers/default.nix#L31
- Which calls [`source ~/.profile`](https://github.com/NixOS/nixpkgs/blob/2d92f70c3224497d04427b333cc17072a5d83a03/nixos/modules/services/x11/display-managers/default.nix#L39) and [`source ~/.xprofile`](https://github.com/NixOS/nixpkgs/blob/2d92f70c3224497d04427b333cc17072a5d83a03/nixos/modules/services/x11/display-managers/default.nix#L46)
- Then, if `logToJournal` is enabled, we call [`exec .../systemd-cat ... "$0" "$@"`](https://github.com/NixOS/nixpkgs/blob/2d92f70c3224497d04427b333cc17072a5d83a03/nixos/modules/services/x11/display-managers/default.nix#L52), which restarts `xsessionWrapper`, but this time with the `_DID_SYSTEMD_CAT` env var set to 1.
- `xsessionWrapper` calls `source ~/.profile` and `source ~/.xprofile` again, but does not infinitely recurse because of the `_DID_SYSTEMD_CAT` env var.

I haven't checked if other OS's do a similar thing. I would guess/hope not. As [@LoveIsGrief recently said](https://github.com/NixOS/nixpkgs/pull/185987#issuecomment-1215334504):

> probably not all .profiles are idempotent.

## The history of this code

I dug into the git history, and found that this systemd-cat stuff was added in https://github.com/NixOS/nixpkgs/commit/c99608c63808f0fe244fe9619ef6d97bf8a5af6f, which put the re-`exec` at the very start of the `xsessionWrapper`, which feels right to me: there's no opportunity for us to go and do something non-idempotent first.

https://github.com/NixOS/nixpkgs/commit/13bb5ff4027bb148754fd1cfdf2a5653d7f77101 moved the re-execing down below a call to `. /etc/profile`. (Later on the `source ~/.xprofile` and `source ~/.profile` were added. I believe they've always been double sourced.) The commit message isn't very informative, but based on [this comment](https://github.com/NixOS/nixpkgs/pull/29401#issuecomment-347016927) in the PR, it sounds like maybe there was an ordering issue where dbus-launch needed to happen before the output redirection? I don't see any evidence of a dbus-launch in here, though...

## A workaround

For now, I've written my `.profile` script to check if `$_DID_SYSTEMD_CAT` is set, and only doing something if it's *not* yet set.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188545
