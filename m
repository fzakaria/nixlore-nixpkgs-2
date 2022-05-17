From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rust-analyzer's inlay hints not appearing in VSCode/VSCodium
Date: Tue, 17 May 2022 12:35:22 +0000
Message-ID: <173388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173388
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Rust-analyzer's inlay hints don't appear when opening a rust project in VSCode/VSCodium.

### Steps To Reproduce
1. Use the following home-manager config:
```nix
  home-manager.users.<name> = {
    programs.vscode = {
      enable = true;
      extensions = [ pkgs.vscode-extensions.matklad.rust-analyzer ];
      userSettings = { "rust-analyzer.trace.server" = "verbose"; };
    };
  };
```
2. Open a rust project
3. Observe that no inlay hints are shown
4. Observe an error in the `Rust Analyzer Language Server` output along the lines of
```
[ERROR rust_analyzer::dispatch] unknown request: Request { id: RequestId(I32(33)), method: "rust-analyzer/inlayHints", params: Object({"textDocument": Object({"uri": String("file:///path/to/project/src/main.rs")})}) }
```
### Expected behavior
Inlay hints are visible.

### Additional context
Probably broken since #171464.

In VSCode version 1.66, official support for [inlay hints via LSP](https://code.visualstudio.com/updates/v1_66#_language-server-protocol) was added. In [release 2022-04-18](https://github.com/rust-analyzer/rust-analyzer/releases/2022-04-18), rust-analyzer switched to this instead of its own custom inlay hints.

The error looks like the rust-analyzer vscode plugin is still trying to use these custom inlay hints even though the server binary is already using the native LSP inlay hints and does not understand the custom messages any more.

I thought #172842 (or maybe #173074) might fix the issues, but it didn't.

I tried updating `pkgs/applications/editors/vscode/extensions/rust-analyzer/default.nix` with the latest release tag, as well as running the update script. When I did that, the error (step 4. of reproduction) stopped being printed, but no inlay hints were displayed even though they were active both in the vscode and rust-analyzer config. The LSP trace looked normal, with vscode advertising its inlay hint capability and rust-analyzer registering itself as inlay hint provider.

### Notify maintainers
@austinbutler
@happysalada
@AleksanderGondek

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.7, NixOS, 22.05 (Quokka), 22.05pre378063.1d7db1b9e4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(joscha): `""`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173388
