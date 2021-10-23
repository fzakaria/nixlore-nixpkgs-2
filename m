From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Sat, 23 Oct 2021 16:57:57 +0000
Message-ID: <93659.c950181032@nixpkgs.nixlore.dev>
In-Reply-To: <93659@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#issuecomment-950181032
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would be also good to check is whether this could benefit from some likely upcoming related changes in systemd and how this might change the interface (see systemd/systemd#16568).

systemd v250 [shall bring](https://github.com/systemd/systemd/pull/19995) the [systemd-creds](https://www.freedesktop.org/software/systemd/man/systemd-creds.html) utility (wrongly announced for v249 in that manpage). I'll have to actually use the new feature to be sure, but so far **I'm looking forward to abandon this `security.gnupg` module in favor of** [`LoadCredentialEncrypted=` and `SetCredentialEncrypted=`](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#LoadCredential=ID:PATH).

**Some pros**:
- Built in `systemd` (when built with `+OPENSSL` which is done by default on NixOS), this brings more portability, and reviewing than this `security.gnupg` module.
- No GnuPG shenanigans...
- No `ExecStartPre=`/`EnvironmentFile=` workarounds for handling `User=`/`DynamicUser=`.
- Can decrypt using a TPM2 security chip and/or a `root`-owned persistent media in `/var/lib/systemd/credential.secret`. I guess this file should enable both unattended and attended decryption (sending this file), but this will need testing.
- No headache to setup `after=`/`wants=`/`requires=` constraints: credentials are always decrypted only when and as long as a service is using them.
- Credentials can be [propagated to containers](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#LoadCredential=ID:PATH).
- Credentials [can expire](https://www.freedesktop.org/software/systemd/man/systemd-creds.html#--not-after=timestamp).
- [At some point](https://github.com/NixOS/nixpkgs/pull/120015) it should also work in the `initrd`.

**Some cons**:
- [Credentials are currently not available in `ExecStartPre=`](https://github.com/systemd/systemd/issues/19604#issuecomment-937541301), hence wrapping `ExecStart=` in a script is needed when the credentials must be merged into a config file (eg. `services.transmission`).
- The new `systemd-creds` must be used instead of the venerable `gpg` and `password-store`.
- I don't see any `systemd-creds` option for using a `credential.secret` outside `/var/lib/systemd/`, thus when preparing on an orchestrating host the credentials for some other host, one may have to reach to that host: `systemd-ask-password -n | ssh root@example systemd-creds encrypt --name=foo - -" >hosts/example/foo.cred`.
- Currently, `systemd` enforces an accumulated credential size limit of 1 MB per unit, should not be a problem for passwords but `security.gnupg` is less limiting.
