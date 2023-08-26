From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `security.acme` security hardening breaks IPv6 resolvers
Date: Sat, 26 Aug 2023 02:36:28 +0000
Message-ID: <251502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251502
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `security.acme` module cannot be used with an IPv6 DNS resolver. The `acme-<domain>.service` unit fails with a log like this:
```
Could not create client: get directory at 'https://acme-v02.api.letsencrypt.org/directory': Get "https://acme-v02.api.letsencrypt.org/directory": dial tcp: lookup acme-v02.api.letsencrypt.org: Temporary failure in name resolution
```### Steps To Reproduce

1. Set up a system such that it has an IPv6 resolver (and no IPv4 resolver) in `/etc/resolv.conf`.
2. Use the `security.acme` module to create certificates for a domain. Use a clean ACME state directory.
3. The service unit fails.

### Expected behavior

`security.acme` should work just as well with IPv6 as with IPv4.

### Additional context

The problem is related to the [security hardening on the systemd services](https://github.com/NixOS/nixpkgs/blob/1476c13422db64b12ee879e4f8715ccac3240285/nixos/modules/security/acme/default.nix#L55-L59) in the module. Commenting out these two properties fixes the problem:
```
RestrictAddressFamilies = [
  "AF_INET"
  "AF_INET6"
];
RestrictNamespaces = true;
```
### Notify maintainers

@NixOS/acme

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.44, NixOS, 23.05 (Stoat), 23.05.20230810.18784aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `""`
 - channels(majiir): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251502
