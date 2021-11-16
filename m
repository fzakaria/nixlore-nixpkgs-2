From: "ajeetdsouza" <ajeetdsouza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cargo-msrv requires rustup to actually run
Date: Tue, 16 Nov 2021 11:29:47 +0000
Message-ID: <146232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146232
X-GitHub-Login: ajeetdsouza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The current nix file for cargo-msrv builds fine, but it throws errors when running because it relies on the rustup command being present in the environment in order for it to actually run.

### Steps To Reproduce
1. Add `pkgs.cargo-msrv` to your Nix file.
2. `nix-shell --pure`
3. `cargo msrv` -- this crashes with an IOError because `rustup` was not found.

### Expected behavior
Nix should include runtime dependencies of packages so that this does not happen.

### Additional context
https://github.com/foresterre/cargo-msrv/issues/187

### Notify maintainers
@ryantm @stephank @otavio @jonringer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.60.1-microsoft-standard-WSL2, Ubuntu, 20.04.3 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(ajeet): `"nixpkgs-21.11pre320922.ee084c02040"`
 - nixpkgs: `/home/ajeet/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146232
