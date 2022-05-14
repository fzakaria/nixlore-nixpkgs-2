From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The `mkShell` should set `NIX_NO_SELF_RPATH = true;` by default
Date: Sat, 14 May 2022 13:28:16 +0000
Message-ID: <173025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173025
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `mkShell` is intended to create a shell to be used by `nix-shell`. Therefore it's `$out` doesn't even exist.

Recently there was a PR https://github.com/NixOS/nixpkgs/pull/153194 that made the shell buildable, but I still think this should be the default.

The `NIX_NO_SELF_RPATH = true;` would ensure that `$out/lib64` and `$out/lib` does not appear in the `$NIX_LDFLAGS`, and this would ensure that any compiled objects in that shell do not get these non-existent paths in their rpath.

### Notify maintainers

@zimbatm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173025
