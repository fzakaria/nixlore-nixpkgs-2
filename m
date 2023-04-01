From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchFromGitHub: bad error when sha256=null
Date: Sat, 01 Apr 2023 15:54:25 +0000
Message-ID: <224233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224233
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In `fetchFromGitHub`, setting the `sha256` attribute to `null` makes it appear that it cannot resolve the host rather than throwing an error saying `null` is a bad value.

### Steps To Reproduce
Steps to reproduce the behavior:
1. In `fetchFromGitHub`, set `sha256=null;`.
2. Try to build the derivation.

### Expected behavior
An error saying `null` is a bad value for the `sha256` attribute.

### Screenshots
Output when sha256=null.
```
$ nix build .#zfs --no-eval-cache -L
warning: Git tree '/home/bakerdn/dev/nix/module-playground' is dirty
source> error checking the existence of https://tarballs.nixos.org/sha256/:
source> curl: (6) Could not resolve host: tarballs.nixos.org
source> trying https://github.com/openzfs/zfs/archive/zfs-2.1.9.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: github.com
source> Warning: Problem : timeout. Will retry in 1 seconds. 3 retries left.
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: github.com
source> Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: github.com
source> Warning: Problem : timeout. Will retry in 4 seconds. 1 retries left.
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: github.com
source> error: cannot download source from any mirror
error: builder for '/nix/store/6z4d6w0hwwjay7vxgv6q4mxhhkk1gflz-source.drv' failed with exit code 1;
       last 10 log lines:
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: github.com
       > Warning: Problem : timeout. Will retry in 1 seconds. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: github.com
       > Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: github.com
       > Warning: Problem : timeout. Will retry in 4 seconds. 1 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: github.com
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/6z4d6w0hwwjay7vxgv6q4mxhhkk1gflz-source.drv'.
error: 1 dependencies of derivation '/nix/store/cbag6cxvswcgs0p7di1x3ssg1ghjrw32-zfs-2.1.9.drv' failed to build
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-139-generic, Linux Mint, 20.3 (Una), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224233
