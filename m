From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Konsole's default profile is read-only
Date: Wed, 04 Aug 2021 22:38:54 +0000
Message-ID: <132715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132715
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In a new Plasma installation, Konsole's default profile is read-only. Attempting to change the profile creates a new profile (fine), but the next time you launch Konsole, it reverts to the default profile.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start Konsole in a clean Plasma installation.
2. Change some profile setting, e.g. the color scheme.
3. Restart Konsole.

### Expected behavior
The default profile is changed.

### Additional context
I think it is likely that Konsole copies its initial default profile settings from the Nix store, so we end up with a read-only file in the user's home directory. We may need to patch Konsole to touch up the file's permissions. This could affect other applications using KConfig.

### Notify maintainers
@ttuegel 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.11.git.08749d02382 (Porcupine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.14`
 - nixpkgs: `/etc/nixos/nixpkgs`

```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132715
