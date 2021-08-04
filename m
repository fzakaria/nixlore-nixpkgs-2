From: "bernadinm" <bernadinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keycloak service cannot enable/install
Date: Wed, 04 Aug 2021 05:13:20 +0000
Message-ID: <132621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132621
X-GitHub-Login: bernadinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I cannot install keycloak on Nixos regardless if I use unstable or stable.

### Steps To Reproduce
Steps to reproduce the behavior:
```
  services.keycloak = {
    enable = true;
    frontendUrl = "keycloak.example.com/auth";
    database.passwordFile = "/run/keys/db_password";
  };
```
### Expected behavior
A clear and concise description of what you expected to happen.

There should not be any errors after running `sudo nixos-rebuild switch`

### Screenshots
If applicable, add screenshots to help explain your problem.

![keycloak-screenshot](https://user-images.githubusercontent.com/8700946/128125183-76df829f-fc8b-46b0-bee6-15f066907a51.png)

### Additional context
Add any other context about the problem here.

I've tested this on unstable as well and its the exact same issue, the only difference is the version for keycloak is `15.0.0` instead of `14.0.0` on stable..

### Notify maintainers

@talyz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/wzach25vwapl3sa6f7gylqank3jhhsin-bash-interactive-4.4-p23-dev
copying path '/nix/store/wzach25vwapl3sa6f7gylqank3jhhsin-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05.2001.d4590d21006 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(miguel): `""`
 - channels(root): `"nixos-21.05.2001.d4590d21006, nixos-unstable-21.11pre305786.aaf9676fbb7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: keycloak
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132621
