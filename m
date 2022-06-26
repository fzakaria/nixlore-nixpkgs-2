From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/hedgedoc: Do not set StateDirectory to an absolute path"
Date: Sun, 26 Jun 2022 10:08:05 +0000
Message-ID: <179168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179168
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#177536

I broke the hedgedoc service by having #177536 merged into master and release-22.05.

```
Jun 25 19:16:19 services systemd[1]: Starting HedgeDoc Service...
Jun 25 19:16:19 services systemd[1431]: hedgedoc.service: Failed to set up mount namespacing: /run/systemd/unit-root/var/lib/hedgedoc/uploads: No such file or directory
Jun 25 19:16:19 services systemd[1431]: hedgedoc.service: Failed at step NAMESPACE spawning /nix/store/zw6fbfhjdnmqkzxgdg0vqlh55ydn79s6-unit-script-hedgedoc-pre-start/bin/hedgedoc-pre-start: No such file or directory
Jun 25 19:16:19 services systemd[1]: hedgedoc.service: Control process exited, code=exited, status=226/NAMESPACE
Jun 25 19:16:19 services systemd[1]: hedgedoc.service: Failed with result 'exit-code'.
Jun 25 19:16:19 services systemd[1]: Failed to start HedgeDoc Service.
```

Resolves #179169

---
GitHub: https://github.com/NixOS/nixpkgs/pull/179168
base-commit: 1e4f051d785391c6ae1fd45521a0ea05eed6b123
