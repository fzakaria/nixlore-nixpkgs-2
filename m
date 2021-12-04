From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [hardening] systemd service permissions default to group "root" even with explicitly set user
Date: Sat, 04 Dec 2021 07:20:35 +0000
Message-ID: <148555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148555
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This is a hardening improvement / defense in depth suggestion. 88029bce39bd485fc07f1b2aa111c3ee9d12e684 accidentally ended up running a service with "root" group because it was not clear that setting a user explicitly would keep the group set to the default "root" value.

IMO it would make sense to never accept an explicitly set User without an explicitly set Group, and possibly vice versa. Someone who actually wants to have "customuser:root" can still do it, but they would have to be explicit about it.

If we have a general consensus on this, the first step would be to audit nixpkgs/nixos to find other occurrences of this pattern (User without Group, or Group without User) and remediating them. Then, we can add an error if one is provided but not the other.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148555
