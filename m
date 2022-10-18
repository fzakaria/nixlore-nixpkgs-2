From: "DrPyser" <DrPyser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing libexec/virtualbox/VBoxSDL in virtualbox package
Date: Tue, 18 Oct 2022 13:44:30 +0000
Message-ID: <196594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196594
X-GitHub-Login: DrPyser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to enable support for virtualbox on my nixos 22.05 machine.

The relevant config snippet:
```
{ pkgs, lib, ... }@inputs:
{
  # virtualisation.libvirtd = {
  #   enable = true;
  # };
  virtualisation.virtualbox = {
    host.enable = true;
    guest.x11 = false;
    host.headless = true;
  };

  # TODO: use latest version(>=2.3.1)
  environment.systemPackages = with pkgs; [
    vagrant
  ];
  # vagrant won't work without nfs support it seems
  # https://nixos.wiki/wiki/Vagrant
  services.nfs.server.enable = true;
  networking.firewall.allowedTCPPorts = [ 2049 ];
  networking.firewall.extraCommands = ''
    ip46tables -I INPUT 1 -i vboxnet+ -p tcp -m tcp --dport 2049 -j ACCEPT
  '';
  # a vagrant plugin must be installed for libvirtd backend support:
  # vagrant plugin install vagrant-libvirt
  # This should be nixified
}
```

Trying to rebuild with this configuration, I get a build failure from the virtualbox package.
```
error: builder for '/nix/store/n5f2gscb06bcn4rzmmm9nbadpb06b0m9-ensure-all-wrappers-paths-exist.drv' failed with exit code 1;
       last 4 log lines:
       > Checking that Nix store paths of all wrapped programs exist... FAIL
       > The path /nix/store/7vfjfm35gv37c24k31rb8zqv6ag6aw5c-virtualbox-6.1.34/libexec/virtualbox/VBoxSDL does not exist!
       > Please, check the value of `security.wrappers."VBoxSDL".source`.
       >
       For full logs, run 'nix log /nix/store/n5f2gscb06bcn4rzmmm9nbadpb06b0m9-ensure-all-wrappers-paths-exist.drv'.
error: 1 dependencies of derivation '/nix/store/9rg84mcdzkx0vhpnl7fqm1rp9lhgpwxi-nixos-system-drpyser-thinkpad-22.05.20220720.26fe761.drv' failed to build
```

### Steps To Reproduce


Steps to reproduce the behavior:
1. Enable virtualbox(see config above)
2. `nixos-rebuild switch`
3. Get build failure.

### Expected behavior
I expected virtualbox to be installed, enabled and configured correctly.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/c86v7bv01y5abwvqaal669hz7n99fcxm-nix-info
copying path '/nix/store/c86v7bv01y5abwvqaal669hz7n99fcxm-nix-info' from 'https://hydra.iohk.io'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.55, NixOS, 22.05 (Quokka), 22.05.20220720.26fe761`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos-21.11.337967.573603b7fdb, nixos-unstable"`
 - channels(drpyser): `"home-manager-21.11, nixos-21.11.337011.e7d63bd0d50, nixos-unstable-22.05pre363562.30d3d79b7d3, nixpkgs-22.05pre363562.30d3d79b7d3"`
 - nixpkgs: `/home/drpyser/.nix-defexpr/channels/nixpkgs`
 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196594
