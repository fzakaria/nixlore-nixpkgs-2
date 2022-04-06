From: "grindhold" <grindhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elmerfem 8.4: nglib-based imports do not work
Date: Wed, 06 Apr 2022 22:20:11 +0000
Message-ID: <167599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167599
X-GitHub-Login: grindhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Opening STEP-files does not work in nixos' build of ElmerGUI 8.4
Apparently all import formats that are provided by the mesh generator `nglib`dont work. Combined with the error message "no [...] mesh generator" leads me to assume there is some build-flag or dependency missing.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Open the executable `ElmerGUI`
2. When the UI shows up after the splash screen, click the leftmost "Open" Button in the toolbar
3. Navigate to and open `~/.nix-profile/share/ElmerGUI/samples/step/pump_carter_sup.stp` [This is a well-known-to-work file that's being referenced by official tutorials of the application] 
4. ElmerGUI will put out "unable to (re)mesh: no input data or mesh generator [...]" in the status bar.

### Expected behavior
The content of the file should show up in the 3D-view of the applilcation

### Notify maintainers
@Wulfsta @markuskowa 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.106, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167599
