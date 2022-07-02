From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] treewide: fix bash exit handlers
Date: Sat, 02 Jul 2022 11:19:09 +0000
Message-ID: <179896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179896
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Copy of commit msg

Transform exit handlers of the form
```bash
trap cleanup EXIT [INT] [TERM] [QUIT] [HUP] [ERR]
  (where cleanup is idempotent)
```
to
```bash
trap cleanup EXIT
```

This fixes a common bash antipattern.

Each of the above signals causes the script to exit. For each signal, bash first handles the signal by running `cleanup` and then runs `cleanup` again when handling EXIT. 
(Exception:  `vscode/*` prevents the second run of `cleanup` by removing the trap in cleanup`).

Simplify the cleanup logic by just trapping exit, which is always run when the script exits due to any of the above signals.

Note: In case of borgbackup, the exit handler is not idempotent, but just trapping EXIT guarantees that it's only run once.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/179896
base-commit: 904cf8a5eea78141dc2287cdf9a149ae7656706e
