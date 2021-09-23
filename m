From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: setting `dev.i915.perf_stream_paranoid` via `boot.kernel.sysctl` doesn't persist reboots
Date: Thu, 23 Sep 2021 15:49:33 +0000
Message-ID: <139182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139182
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It appears that `boot.kernel.sysctl` don't automatically apply its configuration to the system correctly.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Stick the following into `configuration.nix`:
```
boot.kernel.sysctl = {
    "dev.i915.perf_stream_paranoid" = false;
};
```
2. Run `nixos-rebuild switch`
3. Optionally reboot, optionally repeat step 2
4. `sysctl dev.i915.perf_stream_paranoid` will still report `1`

### Expected behavior
`sysctl dev.i915.perf_stream_paranoid` should report `0`

### Additional context

Manually running `systemctl restart systemd-sysctl` after step 2 or 3 will make step 4 report the expected value.

### Notify maintainers
@Mic92 @flokli

### Metadata

```console
┌─[~]
└─[charles@worky]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.64, NixOS, 21.05.3208.8dd8bd8be74 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.3208.8dd8bd8be74"`
 - channels(charles): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - "boot.kernel.sysctl"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139182
