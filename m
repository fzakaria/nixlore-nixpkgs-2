From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: userActivationScripts do not run on login
Date: Mon, 15 Feb 2021 23:15:01 +0000
Message-ID: <113240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113240
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Sometimes users find themselves in an environment where the `userActivationScripts` haven't run yet.

Unless you're doing unusual early boot stuff, the _system_ `activationScripts` have always already run.  It's a simple and useful invariant.  This is implemented by having them run both at startup and on `nixos-rebuild switch`.

The _user_ `userActivationScripts` currently only run at `nixos-rebuild switch`, so users often find themselves in an environment where their `userActivationScripts` haven't run yet — the time between system start-up and the first `nixos-rebuild switch` run — which is typically at least hours and can be indefinite.

`userActivationScripts` should have the same invariant as the system `activationScripts`: unless you're doing unusual early startup stuff, they have always already run.  The same implementation method makes sense: run them both at startup and on `nixos-rebuild switch`.  The user-analogy to startup is login, so userActivationScripts should run at login.

**To Reproduce**
Steps to reproduce the behavior:
1. Configure a userActivationScript.
2. Restart the machine.
3. Log in.

**Expected behavior**
The userActivationScript has run.

**Additional context**


**Notify maintainers**
@peterhoeg


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
 - system/activation/activation-script.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113240
