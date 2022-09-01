From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document `security.acme.certs.<name>.directory` configuration value
Date: Thu, 01 Sep 2022 20:52:56 +0000
Message-ID: <189349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189349
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The configuration value [`security.acme.certs.<name>.directory`](https://search.nixos.org/options?channel=22.05&show=security.acme.certs.%3Cname%3E.directory&from=0&size=50&sort=alpha_asc&type=packages&query=security.acme.certs+directory) is not honored, but at the same time, it is not deprecated as `security.acme.directory` is.

Certificate still land in `/var/lib/acme`, even if specifying another directory for a certificate.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure the `directory` key for a certain *certificate*
2. Renew certs
3. Verify that the certificates have been placed into `/var/lib/acme` and not the directory configured.

### Expected behavior
I'd expect the certificates to be placed in the directory specified.
Even more so, because I didn't notice that the "global" configuration was deprecated, as this isn't shown in the NixOS options search.

### Screenshots
n/a

### Additional context
I'm aware that `security.acme.directory` configuration [has been deprecated](https://github.com/NixOS/nixpkgs/blob/nixos-22.05/nixos/modules/security/acme/default.nix#L768).
Maybe this key should also be deprecated.

However, I strongly feel that wanting to specify the directory is very valid.
In my usecase for example, I have a directory with certificates for various services and access to the corresponding certificates is managed by ACLs, so that services and certain users can access the certificates without elevated permissions.

My workaround is copying the certificates generated into the respective folders using the `postRun` hook.

### Notify maintainers

@NixOS/acme

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.51-hardened1, NixOS, 22.05 (Quokka), 22.05.2777.16236dd7e33`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(da): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189349
