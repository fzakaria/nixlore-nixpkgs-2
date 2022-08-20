From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchFromGitHub cannot unpack for a certain repo
Date: Sat, 20 Aug 2022 09:59:12 +0000
Message-ID: <187570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187570
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```nix

  version = "0.9.1";

  src = fetchFromGitHub {
    owner = "qdrant";
    repo = "qdrant";
    rev = "v${version}";
    sha256 = "";
  };
```
This fails with the following
```fish
error: builder for '/nix/store/6j5rwd1f5kmb832lv6rcqxkyc17sb9lk-source.drv' failed with exit code 1;
       last 10 log lines:
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100   105  100   105    0     0    194      0 --:--:-- --:--:-- --:--:--   194
       > unpacking source archive /build/v0.9.1.tar.gz
       > tar: This does not look like a tar archive
       >
       > gzip: stdin: not in gzip format
       > tar: Child returned status 1
       > tar: Error is not recoverable: exiting now
       > do not know how to unpack source archive /build/v0.9.1.tar.gz
       
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the values given above in a fetcher

### Expected behavior
Should download and unpack the thing.

### Notify maintainers

No meta.maintainers on the file, so mentioning @jtojnar who last committed to the file.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.0, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187570
