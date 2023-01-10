From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/swap: race condition for `mkswap` service
Date: Tue, 10 Jan 2023 02:04:30 +0000
Message-ID: <209982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209982
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The [`mkswap-<device>` service](https://github.com/NixOS/nixpkgs/blob/05a2dfd/nixos/modules/config/swap.nix#L214) fails if the configured swap `device` isn't ready by the time the service runs. This happens because the service does not include any device node dependencies (e.g. `dev-sda1.device`). But it does have this:
```
unitConfig.RequiresMountsFor = [ "${dirOf sw.device}" ];
```
For example, if your swap device is `/dev/disk/by-id/some-device`, then the unit will have `RequiresMountsFor=/dev/disk/by-id`. The [documentation for `RequiresMountsFor`](https://www.freedesktop.org/software/systemd/man/systemd.unit.html#RequiresMountsFor=) reads (emphasis mine):

> Takes a space-separated list of absolute paths. Automatically adds dependencies of type Requires= and After= for **all mount units required to access the specified path**.

This works well when you use a swap file. But if you are using a swap partition, `RequiresMountsFor` does not suffice.

### Steps To Reproduce

By their nature, race conditions are difficult to reproduce. It might be possible to craft a NixOS test that creates the swap device after some delay.

### Expected behavior

The `mkswap-<device>` service should only run once the configured swap device or swap file is ready.

### Additional context

I found this happening on a slow NAS where swap was configured on an mdraid mirror. The mirror would eventually come up, but not before the swap service had already run and failed.

I took a stab at fixing this by adding the appropriate device unit (e.g. `dev-sda1.device`) to `Requires` and `After`. This fixed the issue in my case, but it breaks for swap files (because no matching device node will ever appear).

Would it be appropriate to create two units, one for the swap file case (using `RequiresMountsFor`) and another for the swap device case (using `.device` dependencies)?

### Notify maintainers

@edolstra

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.15, NixOS, 22.11 (Raccoon), 22.11.20221224.dac57a4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `""`
 - channels(majiir): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209982
