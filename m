From: "daef" <daef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teams package is broken
Date: Tue, 21 Feb 2023 09:04:23 +0000
Message-ID: <217473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217473
X-GitHub-Login: daef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I tried to install teams, but the download of the referenced .deb package fails
( https://packages.microsoft.com/repos/ms-teams/pool/main/t/teams/teams_1.5.00.23861_amd64.deb via https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/applications/networking/instant-messengers/teams/default.nix )

```console
$ sudo nixos-rebuild switch --flake ~d/nixig#doti
[sudo] password for d:
building the system configuration...
error: builder for '/nix/store/q52fa2j5bn9cyqvajqk4y350n34sgq1q-teams_1.5.00.23861_amd64.deb.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://packages.microsoft.com/repos/ms-teams/pool/main/t/teams/teams_1.5.00.23861_amd64.deb
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   162    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download teams_1.5.00.23861_amd64.deb from any mirror
       For full logs, run 'nix log /nix/store/q52fa2j5bn9cyqvajqk4y350n34sgq1q-teams_1.5.00.23861_amd64.deb.drv'.
error: 1 dependencies of derivation '/nix/store/4znrzrax77dn8ryyrmzfz6s37jxa0sbf-teams-1.5.00.23861.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sgx3mwjcjidhmnqp92iv411k7nnxvanw-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/95n288gfbmnjc8xvmv3hqb27irilhjj3-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lhwzhm32cy5zw8z06kwfxa35ynjq6wm9-nixos-system-doti-23.05.20230207.fab0908.drv' failed to build

$
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to install teams

### Expected behavior
Teams gets installed

### Notify maintainers
@liff @tricktron 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.10, NixOS, 23.05 (Stoat), 23.05.20230207.fab0908`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217473
