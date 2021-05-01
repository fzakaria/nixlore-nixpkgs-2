From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] metadata fetchers: use umask instead of fetch-and-chmod
Date: Sat, 01 May 2021 23:42:14 +0000
Message-ID: <121449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121449
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

#121293 - chmod leaves opportunity to leak secrets

###### Things done

- Tested that busybox `sh` supports a `umask` command
- Built a NixOS AMI on EC2 against this branch, booted it, and verified that it downloaded metadata with correct permissions.

cc @grahamc , who was also pinged for this change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121449
base-commit: e694182338984855c6446a222f91b827f5faf126
