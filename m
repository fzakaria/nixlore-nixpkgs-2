From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnupg 2.3.x update broke smartcard (Yubikey) support on Darwin
Date: Wed, 19 Jan 2022 13:00:15 +0000
Message-ID: <155629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155629
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

gnupg worked fine on 2.2.x; pinned nixpkgs-unstable to 0432195a4b8d68faaa7d3d4b355260a3120aeeae on my flake.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install gnupg from current nixpkgs-unstable, e.g rev d5dae6569ea9952f1ae4e727946d93a71c507821 & the usual `pkill gpg-agent`
2. Try `gpg --card-status`
3. See it break:
```
> gpg --card-status
gpg: error reading symlink '/proc/curproc/file': No such file or directory
gpg: selecting card failed: Operation not supported by device
gpg: OpenPGP card not available: Operation not supported by device
```
When signing something, you should get pinentry asking you to insert the smartcard - re-plugging has no effect.

### Expected behavior
```
> gpg --card-status
Reader ...........: Yubico YubiKey OTP FIDO CCID
...
```
& signing work etc.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

gpg 2.3.x --version output
```
$ gpg --version
gpg: error reading symlink '/proc/curproc/file': No such file or directory
gpg (GnuPG) 2.3.3
libgcrypt 1.9.4
Copyright (C) 2021 Free Software Foundation, Inc.
License GNU GPL-3.0-or-later <https://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.

Home: /Users/mark/.gnupg
Supported algorithms:
Pubkey: RSA, ELG, DSA, ECDH, ECDSA, EDDSA
Cipher: IDEA, 3DES, CAST5, BLOWFISH, AES, AES192, AES256, TWOFISH,
        CAMELLIA128, CAMELLIA192, CAMELLIA256
AEAD: EAX, OCB
Hash: SHA1, RIPEMD160, SHA256, SHA384, SHA512, SHA224
Compression: Uncompressed, ZIP, ZLIB, BZIP2
```
gpg 2.2.x --version output
```
gpg (GnuPG) 2.2.27
libgcrypt 1.9.4
Copyright (C) 2021 Free Software Foundation, Inc.
License GNU GPL-3.0-or-later <https://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.

Home: /Users/mark/.gnupg
Supported algorithms:
Pubkey: RSA, ELG, DSA, ECDH, ECDSA, EDDSA
Cipher: IDEA, 3DES, CAST5, BLOWFISH, AES, AES192, AES256, TWOFISH,
        CAMELLIA128, CAMELLIA192, CAMELLIA256
Hash: SHA1, RIPEMD160, SHA256, SHA384, SHA512, SHA224
Compression: Uncompressed, ZIP, ZLIB, BZIP2
```
### Notify maintainers

@fpletz @vrthra

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.2.0, macOS 12.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5.1`
 - channels(mark): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/qcyrhggzysrnsm18kxhqy47wd6bvfk99-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155629
