From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3s: Service starts up before network; and doesn't shutdown properly
Date: Sun, 08 Nov 2020 18:53:12 +0000
Message-ID: <103158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103158
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

1. `systemd.services.k3s` doesn't depend on `network-online.target`, which introduces a race and causes spurious `k3s.service` errors.

2. Stopping the service doesn't actually stop the containers, so when shutting the system down we get `systemd-shutdown[1]: Waiting for: containerd-shim`. This causes the shutdown time to go through the roof.

**Additional context**
Kind of related to #98090 because `k3s-killall.sh` could be useful for 2.

**Notify maintainers**
@euank

---
Nonetheless, thanks for maintaining this!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103158
