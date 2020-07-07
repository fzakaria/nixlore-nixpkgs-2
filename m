From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fish and motd options conflicting
Date: Tue, 07 Jul 2020 20:48:13 +0000
Message-ID: <92639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92639
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When `fish` is enabled as default shell and a `motd `message is set, the `fish`'es welcome message is displayed instead of `motd`.

Configuration:
```
programs.fish.enable = true;
users.defaultUserShell = "/run/current-system/sw/bin/fish";
users.motd = "Message of the day";
```
What is displayed:
```
Welcome to fish, the friendly interactive shell
Type `help` for instructions on how to use fish
```
**To Reproduce**
Steps to reproduce the behavior:
1. use the configuration provided
2. login with a new user
3. notice the message of the day

**Expected behavior**
motd to take precedence over fish'es welcome message

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

CC @ocharles @cole-h
**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92639
