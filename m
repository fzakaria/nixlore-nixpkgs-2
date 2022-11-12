From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM resets selected session type on DE updates
Date: Sat, 12 Nov 2022 21:47:52 +0000
Message-ID: <200942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200942
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On every Plasma update (though this most likely happens with other DEs as well), SDDM resets selected session from Plasma Wayland to Plasma X11. My guess is that sddm tracks the last selected session as an absolute path to the session file, and since that file is in the store, the path changes on an update, causing the list to reset.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Boot a configuration with SDDM and Plasma
2. Log in with the Wayland session
3. Boot into another configuration with a different Plasma version
4. Session type is reset to Plasma X11

### Expected behavior
The session dropdown box should keep Wayland as the selected session.

### Notify maintainers

@jtojnar (there's no maintainers for the sddm module as far as I can see, and you touched the value of SessionDir last, so I hope mentioning you is fine)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.77, NixOS, 22.11 (Raccoon), 22.11.20221109.872fcee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200942
