From: "Superfly-Johnson" <Superfly-Johnson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kate doesn't ask for privileged escalation when editing a file owned by root
Date: Sun, 05 Jun 2022 16:00:36 +0000
Message-ID: <176409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176409
X-GitHub-Login: Superfly-Johnson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When editing a file (for instance configuration.nix) with KDE's text editor Kate, the editor would ask for root password when saving the file by using kauth. On NixOS however, Kate simply complains that the user isn't the owner of the file and refuses to overwrite it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install Kate (nix-env -i kate)
2. Open a configuration file in /etc/
3. Attempt saving it. Kate will simply complain the user doesn't own the file instead of asking for escalation.

### Expected behavior
On other distros, Kate would ask for root password before saving the file.

### Additional context
Nix 22.05

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176409
