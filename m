From: "enderger" <enderger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovide: Build against amdvlk
Date: Sun, 16 May 2021 17:26:24 +0000
Message-ID: <123262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123262
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Due to an issue with Neovide, some computers need to use the `amdvlk` driver instead of the standard version. The package works on non-AMD hardware and usually fixes the issue.

**To Reproduce**
Unfortunately, the issue is inconsistent, however on a number of machines attempting to run Neovide causes the crash. It's a known issue.

**Screenshots**
Error message:
```
Ignored client type property: "methods"
Ignored client type property: "attributes"
thread 'main' panicked at 'Failed to create renderer: CreateInstanceError(InstanceError(VkError(ERROR_EXTENSION_NOT_PRESENT)))', src/window/sdl2/mod.rs:456:14
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
**Additional context**
See the Neovide install section.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
> - system: `"x86_64-linux"`
> - host os: `Linux 5.11.16-300.fc34.x86_64, Fedora, 34 (Workstation Edition)`
> - multi-user?: `no`
> - sandbox: `yes`
> - version: `nix-env (Nix) 2.4pre20210317_8a5203d`
> - channels(daniel): `"nixpkgs-21.05pre278688.c0e88185200"`
> - nixpkgs: `/home/daniel/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: neovide
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123262
