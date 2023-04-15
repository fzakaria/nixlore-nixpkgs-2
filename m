From: "Pheoxy" <Pheoxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: podman: container dns not resolving
Date: Sat, 15 Apr 2023 22:45:29 +0000
Message-ID: <226365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226365
X-GitHub-Login: Pheoxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
DNS in podman is no longer working?

I use `--hostname` inside my containers to insure it uses the correct hostname for a created podman network.

I am doing a test of the recent changes in master that relate to my current setup and the only thing that causes issues is podman.
https://github.com/NixOS/nixpkgs/pull/160410
https://github.com/NixOS/nixpkgs/pull/199965

I'm trying to figure out why DNS between container to container and remotes is no longer working. In the Release notes it states:
`podman` now uses the `netavark` network stack. Users will need to delete all of their local containers, volumes, images, etc, by running `podman system reset --force` once before upgrading their systems.

### Steps To Reproduce
1. Setup a NixOS 22.11 machine
2. Update nix-channel to master
3. Then update podman configuration:
```
{ pkgs, ... }:

{
  # Required by podman for rootless mode.
  security.unprivilegedUsernsClone = true;

  virtualisation = {
    podman = {
      enable = true;
      enableNvidia = true;
      dockerSocket.enable = true;
      dockerCompat = true; # Create a `docker` alias for podman.
      autoPrune = {
        enable = true; # Periodically prune Podman Images not in use.
        dates = "weekly";
        flags = [ "--all" ];
      };
      defaultNetwork.settings = {
        dns_enabled = true; # Enable DNS resolution in the podman network.
      };

    };
  };

}
```
As you can see I've removed:
```
# Display dns domains container.host.example.com
      # extraPlugins = [ "domainName": "dns.podman" ];
```
Per:
As this longer works in current master, after reading through the pull requests I have understood it as you only need:
```
podman.defaultNetwork.settings = {
        dns_enabled = true;
};
```
4. Then stop all containers, backup and run `podman system reset --force`
5. Reboot
6. No DNS resolving in containers

### Expected behavior
DNS in containers is working as before.

### Additional context
Documentation is lacking and confusing. Requires reading through countless Pull requests and commits to understand changes which don't work.

Such as,
`podman` now uses the `netavark` network stack. Users will need to delete all of their local containers, volumes, images, etc, by running `podman system reset --force` once before upgrading their systems.

Then what?
This needs to be added?
```
defaultNetwork.settings = {
        dns_enabled = true; # Enable DNS resolution in the podman network.
      };
````

Doing this still requires a DNS plugin or backend, if I understood that `netavark` network stack is a replacement for `dnsname` CNI Plugin then how is it setup?


### Notify maintainers

@marsam @teutat3s @saschagrunert @adisbladis @vdemeester @zowoq 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.22, NixOS, 23.05 (Stoat), 23.05.git.e3ea54f4914`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(dhancock): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226365
