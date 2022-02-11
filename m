From: "yeongsheng-tan" <yeongsheng-tan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MySQL 8.0.28 build fails on darwin intel macOS with "FIDO version must be at least 1.4.0, found ." message
Date: Fri, 11 Feb 2022 09:40:19 +0000
Message-ID: <159191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159191
X-GitHub-Login: yeongsheng-tan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nix develop` with shell.nix having mysql pulls mysql-8.0.28.

shell.nix:
```
{ pkgs ? import <nixpkgs> { } }:
with pkgs;
let
  inherit (pkgs) stdenv;
in mkShell {
  name = "doughnut";
  MYSQL_HOME = builtins.getEnv "MYSQL_HOME";
  MYSQL_DATADIR = builtins.getEnv "MYSQL_DATADIR";
  buildInputs = [
    nodejs-17_x
    yarn
    jdk
    libiconv
    hostname
    inetutils
    openssh
    pkg-config
    libmysqlclient
    libpcap
    patchelf
    cacert
    mysql80
    mysql-client
    mysql_jdbc
  ];
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. After `nix flake update`
```console
warning: updating lock file '/Users/yeongsheng/odd-e_code/doughnut/flake.lock':
• Updated input 'flake-utils':
    'github:numtide/flake-utils/846b2ae0fc4cc943637d3d1def4454213e203cba' (2022-01-20)
  → 'github:numtide/flake-utils/3cecb5b042f7f209c56ffd8371b2711a290ec797' (2022-02-07)
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/8bd55a6a5ab05942af769c2aa2494044bff7f625' (2022-01-25)
  → 'github:NixOS/nixpkgs/1882c6b7368fd284ad01b0a5b5601ef136321292' (2022-02-10)
```
2. `nix develop`
3. Error:
```console
error: builder for '/nix/store/gz1rrn406fhfcd5mlwgq7knf9pi4cy3h-mysql-8.0.28.drv' failed with exit code 1;
       last 10 log lines:
       >   FIDO version must be at least 1.4.0, found .
       >
       >   Please use -DWITH_FIDO=bundled
       > Call Stack (most recent call first):
       >   CMakeLists.txt:1745 (MYSQL_CHECK_FIDO)
       >
       >
       > -- Configuring incomplete, errors occurred!
       > See also "/tmp/nix-build-mysql-8.0.28.drv-0/mysql-8.0.28/build/CMakeFiles/CMakeOutput.log".
       > See also "/tmp/nix-build-mysql-8.0.28.drv-0/mysql-8.0.28/build/CMakeFiles/CMakeError.log".
       For full logs, run 'nix log /nix/store/gz1rrn406fhfcd5mlwgq7knf9pi4cy3h-mysql-8.0.28.drv'.
error: 1 dependencies of derivation '/nix/store/p3iwk3pjywxjqvhk374hzds4d1cixmhy-doughnut-env.drv' failed to build
```
### Expected behavior
Nix shell started with mysql-8.0.28 installed with necessary libraries, scripts and binaries to run in Intel_x86_64 darwin macOS.

### Screenshots
N.A.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
these 7 paths will be fetched (1.61 MiB download, 8.75 MiB unpacked):
  /nix/store/60a0dhxx0rk55an77aqy521kzlrpr6a7-nix-info
  /nix/store/f46h6wmfgqb55ylc28s2mb8wq2jaswwr-bash-interactive-5.1-p12
  /nix/store/ljx9wsa0lnv49gzzxgbcwkczplz6qk15-bash-interactive-5.1-p12-info
  /nix/store/pkqcxrn3idayjksh2h4064v9mff0gx1y-bash-interactive-5.1-p12-doc
  /nix/store/w8qmw3ckxlm6q0hzhwgj9l94zvlsam5d-bash-interactive-5.1-p12-dev
  /nix/store/wfajhw2xs877i2r9a5mapaiw6hqjsagg-bash-interactive-5.1-p12-man
  /nix/store/xpzknx1wdmw6zyxmf1nv67lgklyzwdjf-readline-8.1p0
copying path '/nix/store/pkqcxrn3idayjksh2h4064v9mff0gx1y-bash-interactive-5.1-p12-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/ljx9wsa0lnv49gzzxgbcwkczplz6qk15-bash-interactive-5.1-p12-info' from 'https://cache.nixos.org'...
copying path '/nix/store/wfajhw2xs877i2r9a5mapaiw6hqjsagg-bash-interactive-5.1-p12-man' from 'https://cache.nixos.org'...
copying path '/nix/store/60a0dhxx0rk55an77aqy521kzlrpr6a7-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/xpzknx1wdmw6zyxmf1nv67lgklyzwdjf-readline-8.1p0' from 'https://cache.nixos.org'...
copying path '/nix/store/f46h6wmfgqb55ylc28s2mb8wq2jaswwr-bash-interactive-5.1-p12' from 'https://cache.nixos.org'...
copying path '/nix/store/w8qmw3ckxlm6q0hzhwgj9l94zvlsam5d-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.0`
 - channels(yeongsheng): `"nixpkgs"`
 - channels(root): `""`
 - nixpkgs: `/Users/yeongsheng/.nix-defexpr/channels/nixpkgs`
 - 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159191
