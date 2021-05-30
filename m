From: "RolfNic" <RolfNic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pam.nix broken due to reference to 'plasma5'
Date: Sun, 30 May 2021 15:37:30 +0000
Message-ID: <124973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124973
X-GitHub-Login: RolfNic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The file pam.nix (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/pam.nix) fails to evaluate and attempts to do so result in the following error:
```
error: attribute 'plasma5' missing, at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/security/pam.nix:968:14
```

**Additional context**
This behaviour is likely the result of two recent commits. The first one, from January 10th (https://github.com/NixOS/nixpkgs/commit/b209617ff0a8f26ea1d1fe3716a7fa717a50dd95), was created by @FRidh who replaced all references to 'plasma5' with references to 'plasma5Packages'. The second one, from April 23 (https://github.com/NixOS/nixpkgs/commit/05d334cfe265f021b16c41375e3e5a4c4a07fc74), was created by @ju1m who introduced a new reference to 'plasma5' which is where the build fails.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124973
