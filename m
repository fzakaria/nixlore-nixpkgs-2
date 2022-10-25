From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Updating OpenSSL breaks Nextcloud server 23/24/25 side encryption due to RC4 deprecation
Date: Tue, 25 Oct 2022 12:31:13 +0000
Message-ID: <197726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197726
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Updating openssl breaks Nextcloud server 24/25's (RC4 is deprecated and removed but used in Nextcloud) server side encryption,

PR being developed for a fix upstream : https://github.com/nextcloud/server/pull/25551

Issue mentioning a workaround : https://github.com/nextcloud/server/issues/32003

Workaround mentioned upstream :
```
[provider_sect]
default = default_sect
legacy = legacy_sect

[default_sect]
activate = 1

[legacy_sect]
activate = 1
```
I couldn't make this workaround work on NixOS, just yet, I've attempted:
```nix
  environment.etc = {
    # Creates /etc/openssl.conf
    "openssl.conf" = {
        text = ''
            [provider_sect]
            default = default_sect
            legacy = legacy_sect

            [default_sect]
            activate = 1

            [legacy_sect]
            activate = 1
            '';
            # The UNIX file mode bits
            mode = "0440";
            };
        };
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Updating openssl breaks Nextcloud 24/25's Server Side Encryption

### Expected behavior
Server side encryption should just work.

### Screenshots
Errors on the web interface or in the logs contains one or multiples of the following:
```
OCA\Encryption\Exceptions\MultiKeyDecryptException: multikeydecrypt with share key failed:error:0480006C:PEM routines::no start line
OCA\Encryption\Exceptions\MultiKeyDecryptException: multikeydecrypt with share key failed:error:0308010C:digital envelope routines::unsupported
Sabre\DAV\Exception\ServiceUnavailable: Encryption not ready: multikeydecrypt with share key failed:error:0308010C:digital envelope routines::unsupported
```
### Additional context
Bug due to deprecation of RC4 in OpenSSL by default, not due to Nix/NixOS.

### Notify maintainers

@schneefux @bachp @globin @fpletz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.64, NixOS, 22.11 (Raccoon), 22.11pre420607.969c3ccf30a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos, nixos-old-20.09, nixos-unstable, nixpkgs-unstable"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197726
