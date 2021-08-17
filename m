From: "Ovsyanka" <Ovsyanka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: monotone-1.1-unstable-2021-05-01 genkey fatal error
Date: Tue, 17 Aug 2021 15:53:37 +0000
Message-ID: <134469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134469
X-GitHub-Login: Ovsyanka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`mtn genkey mail@example.com` produces error

> mtn: fatal: Botan::Encoding_Error: Encoding error: PBE-PKCS5 v2.0: Invalid cipher spec SHA-160

```
enter passphrase for key ID [mail@example.com] (...): 
confirm passphrase for key ID [mail@example.com] (...): 
mtn: generating key-pair 'mail@example.com'
mtn: fatal: Botan::Encoding_Error: Encoding error: PBE-PKCS5 v2.0: Invalid cipher spec SHA-160
mtn: This is almost certainly a bug in monotone.
mtn: Please report this error message, the output of 'mtn version --full',
mtn: and a description of what you were doing to 'https://code.monotone.ca/p/monotone/issues/'.
mtn: wrote debugging log to /home/user/.monotone/dump
mtn: if reporting a bug, please include this file
```

```sh
$ cat /home/user/.monotone/dump   
...                                                                                                                                                                                
generating key-pair 'mail@example.com'
```

### Steps To Reproduce

I am on Arch linux and I use this commands to run monotone:

```sh
nix-channel --add https://nixos.org/channels/nixos-unstable unstable
nix-channel --update
nix run unstable.monotone -c mtn genkey mail@example.com
```

### Expected behavior

Succesful creating of the keys, like in monotone-1.1

```
nix-channel --add https://nixos.org/channels/nixos-20.09 nixpkgs
nix-channel --update
nix run nixpkgs.monotone -c mtn genkey mail@example.com                                                                                                                                                           ...
enter passphrase for key ID [mail@example.com] (...): 
confirm passphrase for key ID [mail@example.com] (...): 
mtn: generating key-pair 'mail@example.com'
mtn: storing key-pair mail@example.com in '/home/user/.monotone/keys/'
mtn: storing public key mail@example.com in ''
mtn: key 'mail@example.com' has hash 'c2506fe65cf93f68546944a215a35525f3ebb032'
```

### Notify maintainers

@7c6f434c 

### Metadata

```console
nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                               or@or-dsktp-arch
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.56-1-lts, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixpkgs-20.09.4393.068984c00e0"`
 - channels(or): `"nixpkgs-20.09.4393.068984c00e0, unstable-21.11pre309163.23485f23ff8, nixos-20.09-20.09.4393.068984c00e0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134469
