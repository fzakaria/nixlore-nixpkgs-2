From: "abeforgit" <abeforgit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: woodpecker-cli: fails to find certs
Date: Tue, 02 Aug 2022 19:05:19 +0000
Message-ID: <184875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184875
X-GitHub-Login: abeforgit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Any attempt at using the woodpecker-cli, provided by the package in unstable with the same name, have resulted in an error about not finding the system CA certs.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `woodpecker-cli`
2. correctly configure env vars WOODPECKER_SERVER and WOODPECKER_TOKEN
3. attempt to use any of the commands (e.g. `woodpecker-cli info`)

### Expected behavior
The command works as intended

### Additional context

Exact error:
```
8:54PM ??? github.com/woodpecker-ci/woodpecker/cli/common/zerologger.go:20 > LogLevel = trace
8:54PM ERR github.com/woodpecker-ci/woodpecker/cli/internal/util.go:40 > failed to find system CA certs: <nil>
```
I delved into the go file that spits out the error. It seems they are using the stdlib `crypto/x509` module. That module tries to find cert files in several locations, a classic cause of problems in nix. However, they also (claim to, and as far as I can understand the source, they do) respect the SSL_CERT_FILE and SSL_CERT_DIR env vars, which I've tried to set with `${pkgs.cacert.out}/etc/ss/certs/ca-bundle.crt`, but to no avail.

I originally tried this in the context of a devshell, then globally installed on my nixos system, both with identical results.

It's entirely possible this is a problem in upstream, but in that case surely no one has ever been able to use this package?

### Notify maintainers
@ambroisie

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.56, NixOS, 22.11 (Raccoon), 22.11.20220723.42ca9be`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(arne): `"home-manager-21.11"`
 - channels(root): `"nixos-21.11.335109.00acdb2aa81, home-manager-21.11"`
 - nixpkgs: `/nix/store/v30d42gs5j2x46486d3jrx23hr9qhdvh-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184875
