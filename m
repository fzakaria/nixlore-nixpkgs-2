From: "deifactor" <deifactor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TLP defaults to `powersave` scheduler, which results in terrible performance on recent kernels
Date: Sat, 17 Apr 2021 20:40:05 +0000
Message-ID: <119746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119746
X-GitHub-Login: deifactor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I don't fully understand the details, but according to [this reddit comment](https://www.reddit.com/r/linux/comments/ihdozd/linux_kernel_58_defaults_to_passive_mode_for/g30a0bh?utm_source=share&utm_medium=web2x&context=3), the `powersave` scheduler on kernels 5.8+ on a CPU without hardware p-states will always leave the CPU at its minimum clock rate. I haven't confirmed this by looking at the current CPU frequency directly , but I did confirm that switching back to 5.4 fixed the massive performance regression I noticed, as did the `intel_pstate=active` fix on 5.10.

IMO this should be prevented, though I'm not sure if it's through modifying the upstream TLP config on newer kernels or what.

**To Reproduce**
Steps to reproduce the behavior:
1. Have a CPU that doesn't support hardware pstates
2. Enable TLP, default configuration.
3. Use the latest kernel.

**Notify maintainers**

@abbradar @lovesegfault

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.29, NixOS, 21.05pre283151.e5cc06a1e80 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre283151.e5cc06a1e80, home-manager"`
 - channels(vector): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119746
