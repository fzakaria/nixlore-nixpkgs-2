From: "mz-pdm" <mz-pdm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: podman: Network interface lost after exiting from an attached container
Date: Mon, 12 Jul 2021 17:38:11 +0000
Message-ID: <130031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130031
X-GitHub-Login: mz-pdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When I start a Podman container and attach to it, then exit the container and start it again, its non-loopback network interface is no longer present. When I start and stop the container without attaching to it the network interface is present after the next start, even if it was previously lost.

**To Reproduce**
Steps to reproduce the behavior:
1. Run a Podman container and attach to it, e.g.: `podman run -it --name test debian`.
2. Check the network interfaces: `ip link`. `lo` and `tap0` are present.
3. Run `exit`.
4. Start the container again without attaching to it: `podman start test`.
5. Check the network interfaces: `podman exec test ip link`. Only `lo` is present.
6. Restart the container: `podman stop test; podman start test` (note that `podman restart` may exhibit a similar problem with older versions due to another Podman bug).
7. Check again: `podman exec test ip link`. Both `lo` and `tap0` are present again.

**Expected behavior**
In step 5. above, `tap0` interface is present.

**Additional context**
The problem is present in both 21.05 and unstable.
I'm reporting this issue on NixOS rather than on Podman because I couldn't reproduce it on other distributions.

**Notify maintainers**
@marsam @adisbladis @saschagrunert @vdemeester @zowoq 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.05.1408.9376bf7b342 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.1408.9376bf7b342, nixos-unstable-21.11pre301414.45fc7d4a35c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130031
