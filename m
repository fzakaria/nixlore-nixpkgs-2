From: "ezdac" <ezdac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin.builder: polkit now accesses guarded `system.stateVersion` attribute
Date: Mon, 27 Feb 2023 17:41:21 +0000
Message-ID: <218654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218654
X-GitHub-Login: ezdac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The PR #207958 introduced access-guard of the `stateVersion` attribute for the `darwin.builder`.
Since 2265160fc0b4cc9a38b392ec3b3a3fe18c2e5413 polkit now accesses this attribute, while the darwin.builder actively enables and relies on polkit.
Throwing the error on `stateVersion` access renders the darwin.builder unusable.

The options to fix this:
  - roll back the the `stateVersion` access guard and hardcode the stateVersion to `"23.05"`
  - evaluate whether the polkit changes are really necessary
  - not use polkit (sounds unreasonable)
  


### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs#darwin.builder`

### Expected behavior
The darwin.builder should run without throwing the error.


### Notify maintainers
@roberth 


### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218654
