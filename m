From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `sssctl` can't find the `memberof` module
Date: Tue, 21 Dec 2021 16:23:54 +0000
Message-ID: <151597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151597
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This started with the update from 21.05 to 21.11.

When I execute `sudo sssctl domain-status`, I get the following error:
```
[sssd] [ldb] (0x0010): WARNING: Module [memberof] not found - do you need to set LDB_MODULES_PATH?
[sssd] [ldb] (0x0010): Unable to load modules for /var/lib/sss/db/cache_<MY.DOMAIN>.ldb: (null)
[sssd] [sss_tool_route] (0x0010): Command initialization failed [5] Input/output error
```
Further on, SSSD doesn't work in our setup, neither login nor `getent passwd` works on any ad supplied user. The following message is in the log:
```
There is no server that can be written into kdc info file.
```
So far I believe, both issues are related, e.g. not only the `sssctl` tool but `sssd` itself have issue opening the `.ldb` file due to the missing module.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install a complicated AD setup
2. Run `sssctl domain-status`

### Expected behavior
No error message appears

### Notify maintainers

@bbigras

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.21, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151597
