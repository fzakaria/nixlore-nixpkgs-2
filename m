From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/ssh: take care not to create broken host key files
Date: Mon, 11 Oct 2021 13:29:26 +0000
Message-ID: <141258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141258
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The old logic allowed to generate, depending on the
file system, empty host key files. This could happen
when the system is powered off shortly after first boot.

Because it is only checked if the file exists but not
if the file is actually usable, a new host key would
never be created again, preventing sshd from startup.

By initally writing the keys to a temp file, syncing
and finally renaming to the final name, it is now
guaranteed that the file is either there and readable
or completely missing, causing it to be generated
again.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141258
base-commit: 3abf4b55b7c991909fde3115827d398dd7c5a299
