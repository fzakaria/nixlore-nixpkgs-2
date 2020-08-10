From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Configuration checks during activation phase
Date: Mon, 10 Aug 2020 15:19:41 +0000
Message-ID: <95090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95090
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently check configuration for a small number of services that allow configuration checks in the sandbox. Many daemons however require access to certain resources i.e. secret files or network hosts that are not available in the sandbox. It would be helpful to be able to run configuration checks that various services exposes after `/etc` has been set up but before any services has been restarted. 
Currently `activationPhase` is not supposed to fail, however when doing a `nixos-rebuild switch` rather than on bootup we could actually fail and rollback `/etc` back to the old state and print warnings messages in the bootup phase. This `checkPhase` should also have an option to ignore warnings when doing `switch` in case a check is broken and the user need to perform an upgrade to fix it forcefully.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95090
