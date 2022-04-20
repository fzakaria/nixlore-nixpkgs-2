From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresql: add listenAddress
Date: Wed, 20 Apr 2022 16:39:29 +0000
Message-ID: <169458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169458
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`enableTCPIP` is incorrectly defined, as currently you are only disabling binding to all [recte external] interfaces. To actually disable TCP/IP, you want `listen_addresses = ''`. I am unclear on how exactly compatibility would work for this issue, since the desired behaviour is incompatible with the current set.

https://github.com/NixOS/nixpkgs/blob/147b03fa8ebf9d5d5f6784f87dc61f0e7beee911/nixos/modules/services/databases/postgresql.nix#L288

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169458
