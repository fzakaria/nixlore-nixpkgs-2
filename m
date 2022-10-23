From: "DavSanchez" <DavSanchez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Collision between pandoc-crossref and haskell-language-server (libHShaddock)
Date: Sun, 23 Oct 2022 16:04:02 +0000
Message-ID: <197389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197389
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Ttrying to switch to a setup using both `haskellPackages.haskell-language-server` and `haskellPackages.pandoc-crossref` causes this error:

```console
 > error: collision between `/nix/store/kb1m1wp35d90cfwds6insy79rx26npjn-pandoc-crossref-0.3.13.0/lib/links/libHShaddock-library-1.10.0-JE5iPDDobj72f6xOR2JdOh-ghc9.0.2.dylib' and `/nix/store/viz4yf7y0pibv5cd0sqxmx45cyjvy3dz-haskell-language-server-1.8.0.0/lib/links/libHShaddock-library-1.10.0-JE5iPDDobj72f6xOR2JdOh-ghc9.0.2.dylib'
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `haskellPackages.haskell-language-server` to your packages
2. Add `haskellPackages.pandoc-crossref` to your packages
3. Try to switch.

### Expected behavior
These 2 packages should be able to be installed together.

### Additional context
I'm also using nix-darwin and home-manager, but I think this is a nixpkgs issue.

### Notify maintainers
@maralorn (for HLS, not sure who to tag for pandoc-crossref).

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(david): `"darwin"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Thank you very much!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197389
