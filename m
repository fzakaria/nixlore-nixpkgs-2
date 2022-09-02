From: "dedsm" <dedsm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 1password gui fails to open file dialog
Date: Fri, 02 Sep 2022 10:15:50 +0000
Message-ID: <189429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189429
X-GitHub-Login: dedsm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to attach a file to a secret, 1password exits with an error:
`GLib-GIO-ERROR **: No GSettings schemas are installed on the system`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open 1password
2. Edit a password
3. Try to attach a file

### Expected behavior
File dialog opens

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I managed to solve it (in a pretty much trial and error, not fully understanding) by overriding the attributes as described here: https://nixos.wiki/wiki/Packaging/Quirks_and_Caveats

also adding gtk to the buildInputs:
```
  programs._1password-gui = {
    enable = true;
    polkitPolicyOwners = [ "david" ];
    gid = 5001;
    package = unfree._1password-gui.overrideAttrs (oldAttrs: rec {
      nativeBuildInputs = [ pkgs.wrapGAppsHook ];
      buildInputs = [ pkgs.gtk3 ];
    });
  };
```
The file open dialog shows _but_ it's not the same as in the rest of the system

### Notify maintainers

@timstott @savannidgerinel @maxeaubrey @SebTM

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.3, NixOS, 22.05 (Quokka), 22.05.2777.16236dd7e33`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-unstable"`
 - channels(david): `"home-manager-22.05.tar.gz, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189429
