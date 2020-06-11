From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Add socket-based IPFS support
Date: Thu, 11 Jun 2020 20:53:49 +0000
Message-ID: <90157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90157
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does a few things:

- Previously we had three services for different config flavors. This is
confusing because only one instance of IPFS can run on a host / port
combination at once. So move all into ipfs.service, which contains the
configuration specified in services.ipfs.

- Cleanup; Remove unused auto-migrate feature, remove wrapper usages

- Add startWhenNeeded for systemd-based socket/tcp activation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90157
base-commit: 2fc097ad74d8d04aa512ac8d49948cd61afe6eaa
