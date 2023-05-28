From: "jhvst" <jhvst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: himalaya: notmuch-backend not built despite feature set true
Date: Sun, 28 May 2023 11:31:31 +0000
Message-ID: <234604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234604
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Seemingly, `cargoBuildFlags = [ "--features=notmuch-backend" ];` has to be set for `notmuch` feature to be enabled.

However, even after this is set, and when `notmuch` works for a given mailbox, opening `himalaya` shows no results.

### Steps To Reproduce
Steps to reproduce the behavior:
1. create an overlay in which `withNotmuchBackend` is set to true
2. there will be an error saying that `notmuch` is not a valid backend
3. create an overlay that sets `cargoBuildFlags`, and it now 2. disappears, but no mail is shown

### Expected behavior

After enabling the feature flag, I would expect `notmuch` to be built, specifically, I don't expect 2. to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Connected to https://github.com/nix-community/home-manager/issues/2888

### Notify maintainers

@soywod @toastal @yanganto

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixpkgs"`
 - channels(juuso): `"darwin, home-manager, nixpkgs"`
 - nixpkgs: `/Users/juuso/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234604
