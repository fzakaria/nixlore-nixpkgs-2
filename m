From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapQtAppsHook broken on macOS
Date: Thu, 29 Oct 2020 13:15:23 +0000
Message-ID: <102044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102044
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The convenience function `wrapQtAppsHook` does not work on macOS. The calls `patchelf` like so:
```
            patchelf --print-interpreter "$file" >/dev/null 2>&1 || continue
```
If the calls succeeds `wrapQtApp` is called with`$file` as argument. Since `patchelf` is not installed, this always fails, skip all files, and binaries are not properly wrapped – and hence fail to execute.

As a work-around I had to call `wrapQtApp` manually in the `preFixup` phase. It did it's thing, wrapped the binary properly and I could run the binary without issues.

**To Reproduce**
Steps to reproduce the behavior:
1. Build an arbitrary Qt app on macOS (for example gpxlab or glogg, but really any Qt app works …)
2. Compile and install under Linux, to see wrapping working
3. Disable manual call to `wrapQtApp`
4. Compile and install under macOS to see wrapping via the hook doing nothing
5. Verify that the app under macOS is indeed not wrapped and fails to execute

**Expected behavior**

Properly wrapped application. Wrapping itself works, as evidenced by a manual call to `wrapQtApp`, but have the hook not depend on `patchelf` on macOS or at least ** give a warning **  and give a warning in the manual.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/12pkkc7l378r75xz1kvh39wlk1p4gw7w-DarwinTools-1
  /nix/store/zvir75d0b5swjva0xkyxcidpagf7jpdv-nix-info
copying path '/nix/store/12pkkc7l378r75xz1kvh39wlk1p4gw7w-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/zvir75d0b5swjva0xkyxcidpagf7jpdv-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(hannesweisbach): `""`
 - channels(root): `"nixpkgs-20.09pre242465.bd649f4f55c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102044
