From: "aolasz" <aolasz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: User home directory permissions are hardcoded to be 0700
Date: Tue, 30 Nov 2021 13:21:37 +0000
Message-ID: <148013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148013
X-GitHub-Login: aolasz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The user's home directory permissions (mode 0700) are hardcoded in update-users-groups.pl:
https://github.com/NixOS/nixpkgs/blob/2553aee74fed8c2205a4aeb3ffd206ca14ede60f/nixos/modules/config/update-users-groups.pl#L213

Suggestion:
Please add an extra option e.g.
`users.users.<name>.homePermissions`
which might propagate to update-users-groups.pl via the json file created by
https://github.com/NixOS/nixpkgs/blob/2553aee74fed8c2205a4aeb3ffd206ca14ede60f/nixos/modules/config/users-groups.nix#L412

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148013
