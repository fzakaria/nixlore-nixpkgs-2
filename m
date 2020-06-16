From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binwalk does not compile on macOS
Date: Tue, 16 Jun 2020 13:55:46 +0000
Message-ID: <90608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90608
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`binwalk` and `binwalk-full` seem to be the same package. They both depend on `pyqtgraph`, which is not supposed to be the case for `binwalk`. Since `pyqtgraph` depends on `qt`, which only compiles on Linux, I can't install `binwalk` on my Mac.

**To Reproduce**
Steps to reproduce the behavior (on NixOS):
1. Execute `nix-build -A python38Packages.binwalk`
2. The store path ends up being `/nix/store/4g5416m9m29jdim7wprwfv2pnpzvn1mh-python3.8-binwalk-2.2.0`
3. Execute `nix-build -A python38Packages.binwalk-full`
4. The store path ends up also being `/nix/store/4g5416m9m29jdim7wprwfv2pnpzvn1mh-python3.8-binwalk-2.2.0`
5. Replace `{ };` at the end of the `binwalk` definition in `pkgs/top-level/python-packages.nix` with `{ pyqtgraph = null; };`
6. Execute `nix-build -A python38Packages.binwalk` again
7. The store path ends up being `/nix/store/1srrlr80dkbprzwkawwpf50aykqrjrf3-python3.8-binwalk-2.2.0`, which is different from before
8. Execute `nix-build -A python38Packages.binwalk-full` again
9. The store is still the same as before: `/nix/store/4g5416m9m29jdim7wprwfv2pnpzvn1mh-python3.8-binwalk-2.2.0`

**Expected behavior**
I expect the non-full version of `binwalk` to not depend on `pyqtgraph`.

**Notify maintainers**
@k0ral 
@costrouc I think you introduced this bug in b14225b37b8be86fde3c54d75cd9c2b273d5f99b.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.2-arch1-1, NixOS, 20.03.2157.db31e48c5c8 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2157.db31e48c5c8"`
 - channels(u): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python38Packages.binwalk
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90608
