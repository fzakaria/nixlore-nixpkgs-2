From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python dependencies are no longer checked
Date: Sun, 03 Sep 2023 13:50:50 +0000
Message-ID: <253131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253131
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The python tooling does not enforce the presence of dependencies at build time when `doCheck` is set to false.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build github/lourkeur/nixpkgs-python-dependency-bypass`


### Expected behavior
The build should fail with `ERROR; Could not find a version that satisfies the requirement [...]`

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Introduced in #248866

### Notify maintainers

@tjni and @FRidh for the bisected commits (6c85fff302615c62bf4f632bca661bc48298b0a3,0d7647889c6701d8a0e6fa784e886012011ca2d8)


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.47, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/etc/nix/channels/nixos`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253131
