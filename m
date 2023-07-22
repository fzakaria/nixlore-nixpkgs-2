From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `Could not initialize Python interpreter` when using `vscode-lldb`
Date: Sat, 22 Jul 2023 18:49:08 +0000
Message-ID: <244882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244882
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`Could not initialize Python interpreter` error appears in DEBUG CONSOLE in VSCodium when using `vscode-lldb`.

### Steps To Reproduce

NOTE: although I use Rust in my error reproduction steps, this error seems to happen with _any_ language that CodeLLDB supports. Rust is simply the one I am most familiar with -- so feel free to use something else in testing.

Steps to reproduce the behavior:

1. add `environment.systemPackages` to system nix expression:

```nix
environment.systemPackages = with pkgs; [
  (vscode-with-extensions.override {
      vscode = vscodium;
      vscodeExtensions = with vscode-extensions; [
        vadimcn.vscode-lldb
      ];
  })
];
```

2. Navigate to, or create a Rust project: `cargo new myproject; cd myproject`
3. Open in VSCodium: `codium .`, and attempt to compile (`F5`)

Notice DEBUG CONSOLE output: `Could not initialize Python interpreter - some features will be unavailable (e.g. debug visualizers).`

### Expected behavior

Debug console should not show this error.

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/28266167/7b42d5fb-b865-467d-b434-c1bf4eb01d3c)

### Additional context
Add any other context about the problem here.

### Notify maintainers


@nigelgbanks

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.12, NixOS, 23.05 (Stoat), 23.05.20230709.8df7a67`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244882
