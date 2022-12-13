From: "PoustouFlan" <PoustouFlan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: liberation-circuit: core dumped when loading/saving files
Date: Tue, 13 Dec 2022 13:02:59 +0000
Message-ID: <205910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205910
X-GitHub-Login: PoustouFlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to load a multi-binary, a GLib error occurs on the terminal, and liberation-circuit crashes.
In fact, this appears when interacting with anything using files: Saving a code, loading a code, and saving a multi-binary.
This causes the player to have no way to program his processes.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p liberation-circuit`
2. `liberation-circuit`
3. Start
4. Start
5. Te
6. Load multi-binary

### Expected behavior
A window should appear to select a file

### Additional context
This is the error appearing in the terminal :
```console
(libcirc:6868): GLib-GIO-ERROR **: 13:58:44.862: No GSettings schemas are installed on the system
/nix/store/c7ij90b98dlk33jr66pbcp33yk4xsdmc-liberation-circuit-unstable-2022-01-02/opt/liberation-circuit/launcher.sh: line 2:  6868 Trace/breakpoint trap   (core dumped) ./libcirc "$@"
```

### Notify maintainers
@emilytrau 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[nix-shell:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.05 (Quokka), 22.05.3767.6107f97012a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(poustouflan): `"home-manager-22.05.tar.gz"`
 - channels(root): `"nixos-22.05, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205910
