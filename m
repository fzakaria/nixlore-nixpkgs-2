From: "f0x52" <f0x52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mastodon module regression 23.05
Date: Mon, 05 Jun 2023 13:05:58 +0000
Message-ID: <236085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236085
X-GitHub-Login: f0x52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[These changes](https://github.com/NixOS/nixpkgs/pull/117126) have made the Mastodon module config more opinionated than it used to be:
- [this assertion](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/services/web-apps/mastodon.nix#L570) prevents configuration with `createLocally = false` and `host = "/run/postgresql"`, even though that's a perfectly valid setup. Workaround for now is setting `host = "/var/run/postgresql"`
- https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/services/web-apps/mastodon.nix#L657 forces the passwordFile to be set (`/dev/null` seems to work) even though it's not needed, like when using peer auth

### Expected behavior
Remove the assertion outright? The passwordFile script can use a `lib.optionalString` like is done [here](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/services/web-apps/mastodon.nix#L632)

### Notify maintainers
@erictapen @happy-river @Izorkin

ref https://github.com/NixOS/nixpkgs/pull/117126#issuecomment-1576750168

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236085
