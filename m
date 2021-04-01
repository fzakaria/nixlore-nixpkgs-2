From: "dshkyra" <dshkyra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot download pam-krb5-4.9.tar.gz
Date: Thu, 01 Apr 2021 14:43:54 +0000
Message-ID: <118254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118254
X-GitHub-Login: dshkyra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
An error occurs when trying to download pam-krb5-4.9.tar.gz
```
trying https://archives.eyrie.org/software/kerberos/pam-krb5-4.9.tar.gz
% Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
Dload  Upload   Total   Spent    Left  Speed
0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download pam-krb5-4.9.tar.gz from any mirror
error: build of '/nix/store/y2j9impis76sv05r0qvsyfssrd81lm1d-pam-krb5-4.9.tar.gz.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. Fetch url in `nix repl`:
    ```
    builtins.fetchurl { url = "https://archives.eyrie.org/software/kerberos/pam-krb5-4.9.tar.gz"; sha256 = "0kzz6mjkzw571pkv684vyczhl874f6p7lih3dj7s764gxdxnv4y5"; }
    ```
    Output:
    ```
    error: unable to download 'https://archives.eyrie.org/software/kerberos/pam-krb5-4.9.tar.gz': HTTP error 404
    ```
**Expected behavior**
The derivation can be built successfully.

**Screenshots**
N/A

**Additional context**
The package is needed on Linux and doesn't really affect MacOS.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.4`
 - channels(user): `""`
 - channels(root): `"nixpkgs-20.09pre221814.10100a97c89"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118254
