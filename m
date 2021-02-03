From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OctoPrint build breaks on unstable because of a missing watchdog==0.10.4 dependency
Date: Wed, 03 Feb 2021 21:06:16 +0000
Message-ID: <111810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111810
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Building `octoprint` on the latest unstable channel (currently commit https://github.com/NixOS/nixpkgs/commit/fab6fcdceb2560a4ab943830a2b1632458c7a6ff) fails due to pip not being able to find `watchdog==0.10.4`.

**To Reproduce**
Steps to reproduce the behavior:
1. Update to the latest unstable channel.
2. Run `nix-shell -p octoprint` to trigger a build
3. Observe the breakage (:

**Expected behavior**
I expected the build to not break.

**Screenshots**
`nix-shell -p octoprint`
```
[..cut..]
ERROR: Could not find a version that satisfies the requirement watchdog==0.10.4 (from octoprint)
ERROR: No matching distribution found for watchdog==0.10.4
builder for '/nix/store/4v8asgaqddjq6h37r9i8i2cfiin7w1wg-python3.8-OctoPrint-1.5.3.drv' failed with exit code 1
error: build of '/nix/store/4v8asgaqddjq6h37r9i8i2cfiin7w1wg-python3.8-OctoPrint-1.5.3.drv' failed
```

**Additional context**
- I don't know much about python tooling so I can't fix this on my own. 
- This didn't happen before I updated to the latest unstable. (I was a few weeks behind)

**Notify maintainers**
@abbradar @gebner @WhittlesJr

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.89, NixOS, 21.03pre267696.fab6fcdceb2 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre267696.fab6fcdceb2"`
 - channels(ron): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: octoprint
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111810
