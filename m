From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virt-manager: missing Gsettings schema
Date: Sat, 12 Mar 2022 22:47:24 +0000
Message-ID: <163912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163912
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Commit b46d276bbea10aca61be2df1d2ab47ade50b92d7 (virt-manager 3.2.0 -> 4.0.0) introduced a regression on my swaywm desktop: virt-manager silently fails to run.  The preceding commit fcc7311dc7567993a6ef84d61a2fbd4532bbabda works fine.  Running with `--debug` prints the following:

```sh
[Sat, 12 Mar 2022 17:27:48 virt-manager 65172] DEBUG (cli:204) Launched with command line: /nix/store/a2flia871mcaavr0x4g406gvpxbk11k4-virt-manager-4.0.0/bin/virt-manager --debug
[Sat, 12 Mar 2022 17:27:48 virt-manager 65172] DEBUG (virtmanager:167) virt-manager version: 4.0.0
[Sat, 12 Mar 2022 17:27:48 virt-manager 65172] DEBUG (virtmanager:168) virtManager import: /nix/store/a2flia871mcaavr0x4g406gvpxbk11k4-virt-manager-4.0.0/share/virt-manager/virtManager

(virt-manager:65172): dbind-WARNING **: 17:27:48.550: AT-SPI: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
[Sat, 12 Mar 2022 17:27:48 virt-manager 65172] DEBUG (virtmanager:205) PyGObject version: 3.42.0
[Sat, 12 Mar 2022 17:27:48 virt-manager 65172] DEBUG (virtmanager:209) GTK version: 3.24.31

(virt-manager:65172): GLib-GIO-ERROR **: 17:27:48.563: Settings schema 'org.virt-manager.virt-manager' is not installed
Trace/breakpoint trap (core dumped)
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `virt-manager --debug`


### Expected behavior
virt-manager starts without errors.

### Additional context

```nix
{
  programs.sway = {
    enable = true;
    extraPackages = with pkgs; [
      swaylock swayidle dmenu rofi
      glib # for gsettings command
      gnome.adwaita-icon-theme
      wl-gammactl
    ];
    extraOptions = [ "--verbose" ];
    wrapperFeatures = {
      base = true;
      gtk = true;
    };
  };

  virtualisation.libvirtd = {
    enable = true;
    onBoot = "ignore";
    onShutdown = "shutdown";

    qemu = {
      ovmf = {
        enable = true;
        package = pkgs.OVMFFull;
      };
      runAsRoot = false;
      swtpm.enable = true;
    };
  };
}
```

### Notify maintainers
@lovesegfault

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.27, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163912
