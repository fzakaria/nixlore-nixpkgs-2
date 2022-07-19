From: "paweld2" <paweld2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenSSL, enable engine_pkcs11 for opensc and p11.
Date: Tue, 19 Jul 2022 20:43:26 +0000
Message-ID: <182135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182135
X-GitHub-Login: paweld2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I would like to enable the opensc pkcs11 engine for openssl, as described in this page:
https://github.com/OpenSC/libp11#using-the-engine-from-the-command-line

I manage to make it work, but using fixed /nix/store/ links in a prepared command. Details below.

Maybe the best would be a overwrite to the openssl package to generate the configuration, but I do not know how to update the package file /nix/store/..../ssl/openssl.cnf. There must be a better solution.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install packages openssl, opensc, libp11, p11-kit
2. Create /etc/ssl/openssl.cnf in /etc/nixos/configuration.nix :
```
environment.etc."ssl/openssl.cnf".text = ''
  openssl_conf = openssl_init
  [openssl_init]
    engines=engine_section
  [engine_section]
    pkcs11 = pkcs11_section
  [pkcs11_section]
    engine_id = pkcs11
    dynamic_path = ${pkgs.libp11}/lib/engine/libpkcs11.so
    MODULE_PATH = ${pkgs.opensc}/lib/pkcs11/opensc-pkcs11.so
    init = 0
  '';
```
3. nixos-rebuild switch
4. execute openssl engine -t

### Expected behavior
Result is:
```
(rdrand) Intel RDRAND engine
     [ available ]
(dynamic) Dynamic engine loading support
     [ unavailable ]
```
Expected is:
```
(rdrand) Intel RDRAND engine
     [ available ]
(dynamic) Dynamic engine loading support
     [ unavailable ]
(pkcs11) pkcs11 engine
     [ available ]
```
### Additional context
I made it work using the following command:
```
openssl << EOF
engine dynamic -pre SO_PATH:/nix/store/hnjqm5cabvqhskcdnkyqy7lgrvrhkym5-libp11-0.4.11/lib/engines/libpkcs11.so -pre ID:pkcs11 -pre NO_VCHECK:1 -pre LIST_ADD:1 -pre LOAD -pre MODULE_PATH:/nix/store/khczqiqmdjkqgg6dmjwy98zrkvllxjm0-opensc-0.22.0/lib/pkcs11/opensc-pkcs11.so -pre VERBOSE
engine -t
EOF
```
The problem is that I have the /nix/store/ links hardcoded.

I verified with "strace openssl", and the configuration is not read from /etc/ssl/openssl.cnf, but from /nix/store/....openssl/etc/ssl/openssl.cnf

### Notify maintainers
@mweinelt option is missing on openssl1.1.1q, but It is not related to that specific version.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.10, NixOS, 22.05 (Quokka), 22.05.1711.c06d5fa9c60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05"`
 - channels(pawel): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182135
