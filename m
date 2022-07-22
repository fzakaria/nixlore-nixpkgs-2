From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hyper terminal cannot install extensions from commandline
Date: Fri, 22 Jul 2022 07:59:28 +0000
Message-ID: <182439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182439
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I would expect that hyper from nixpkgs is configured to install extensions under home and hence should experience write problems.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install hyper on nixos 22.05
2. open hyper
3. run `hyper i hypercwd`

the output is
```
Disabling Chromium GPU blacklist
running in prod mode
electron will open file:///nix/store/qck6vxdz7akk39lzdyq9hjibkazvr04w-hyper-3.2.1/opt/Hyper/resources/app.asar/index.html
Setting Hyper as default client for ssh:// protocol
[50138:0722/095746.855938:ERROR:sandbox_linux.cc(377)] InitializeSandbox() called with multiple threads in process gpu-process.
Linking HyperCLI
Hyper CLI installation failed Symlink creation failed: undefined undefined
Checking for notification messages
No matching notification messages
```
and a new hyper terminal window is launched


### Expected behavior
just install and work

### Notify maintainers
@puffnfresh @fabiangd

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 5.18.12, NixOS, 22.05 (Quokka), 22.05.1859.c93e5ab157b`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.8.1`
- channels(root): `"nixos-22.05, nixos-unstable"`
- channels(user): `"nixos-21.05.1226.f77036342e2"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182439
