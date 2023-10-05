From: "SayantanRC" <SayantanRC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postman cannot be downloaded from nixpkgs.
Date: Thu, 05 Oct 2023 08:57:33 +0000
Message-ID: <259147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259147
X-GitHub-Login: SayantanRC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Postman cannot be downloaded and installed from nix packages.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open terminal
2. Type `nix-shell -p postman` (this also happens if postman is added in the config file)

This results in the following error:
```
these 2 derivations will be built:
  /nix/store/0ryvqmib5dp3znj20qy9zq6dfsapw0ny-postman-10.12.0.tar.gz.drv
  /nix/store/jlb4liv4lr3zspn3043d0zmyi3wh723y-postman-10.12.0.drv
building '/nix/store/0ryvqmib5dp3znj20qy9zq6dfsapw0ny-postman-10.12.0.tar.gz.drv'...

trying https://dl.pstmn.io/download/version/10.12.0/linux64
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download postman-10.12.0.tar.gz from any mirror
error: builder for '/nix/store/0ryvqmib5dp3znj20qy9zq6dfsapw0ny-postman-10.12.0.tar.gz.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://dl.pstmn.io/download/version/10.12.0/linux64
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download postman-10.12.0.tar.gz from any mirror
       For full logs, run 'nix log /nix/store/0ryvqmib5dp3znj20qy9zq6dfsapw0ny-postman-10.12.0.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/jlb4liv4lr3zspn3043d0zmyi3wh723y-postman-10.12.0.drv' failed to build
```
### Expected behavior
The command should work.

### Screenshots

### Additional context

### Notify maintainers

@johnrichardrinehart  @evanjs @tricktron @Craftzman7

### Metadata
```console
[sayantan@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.51, NixOS, 23.05 (Stoat), 23.05.20230910.d44c0ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259147
