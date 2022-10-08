From: "miniBill" <miniBill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vscode crashes on Aarch64/Apple Silicon
Date: Sat, 08 Oct 2022 22:59:21 +0000
Message-ID: <195153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195153
X-GitHub-Login: miniBill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Visual Studio Code crashes on startup

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p vscode
2. code
3. `/nix/store/1vcp9adz3wmsgknfcigspn6ns2nlnax0-vscode-1.69.2/bin/.code-wrapped: line 63:  3056 Segmentation fault      ELECTRON_RUN_AS_NODE=1 "$ELECTRON" "$CLI" --ms-enable-electron-run-as-node "$@"`

### Additional context
I'm running this inside Asahi Linux. Not sure if the bug is related to aarch64 or to Apple Silicon in particular.

### Notify maintainers
@eadwu @Synthetica9 @maxeaubrey @bobby285271 

### Metadata
```console
[minibill@samyazaz:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.19.0-asahi-5-1-ARCH, Arch Linux ARM, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixpkgs-22.05"`
 - channels(minibill): `"home-manager-22.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195153
