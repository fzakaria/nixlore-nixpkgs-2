From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-runner: systemd hardening too restrictive
Date: Fri, 15 Jul 2022 07:24:11 +0000
Message-ID: <181573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181573
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

#163030 introduced systemd syscall filtering which seems overly restrictive for common use cases.

### Steps To Reproduce

- We use `cargo-tarpaulin` for coverage reports of our Rust projects which makes use of the _ptrace(2)_ system call (denied by `~@debug`).
- Android projects commonly rely on `arm-linux-androideabi-ar` which uses _chown(2)_ (denied by `~@privileged`).

### Expected behavior

In my opinion, those use cases are too common and should work out of the box. Also, workflow failures are difficult to debug if syscall filtering (or any hardening) steps in.

I'd suggest to revise the syscall filtering:

https://github.com/NixOS/nixpkgs/blob/26839ce8e094340fb89a718b07a4807eebd984f4/nixos/modules/services/continuous-integration/github-runner.nix#L304-L310

Also, it might help with debugging or employing a custom hardening configuration if we add a module option `enableHardening` which defaults to `true`.

### Notify maintainers

@newAM @kfollesdal 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.6, NixOS, 22.11 (Raccoon), 22.11.20220629.cf3ab54`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - nixpkgs: `/nix/store/8mik2m5inkjin29v5gv5zc2jji4lab3l-source`
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181573
