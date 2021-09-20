From: "dbeckwith" <dbeckwith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KeePass cannot save config
Date: Mon, 20 Sep 2021 18:40:42 +0000
Message-ID: <138737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138737
X-GitHub-Login: dbeckwith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The KeePass application is unable to save its configuration state because of FS permissions.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `<nixos-unstable>.keepass` to `environments.systemPackages` in `configuration.nix`
2. Run KeePass
3. Close KeePass
4. Get an error as the application tries to save its state (see screenshot)

### Expected behavior
The application to close and save its state successfully.

### Screenshots
![image](https://user-images.githubusercontent.com/1279939/134055326-febcf537-a74d-453a-9a1d-0bdd14928f3c.png)

### Additional context
System is NixOS 21.05, but the issue is only present with the `unstable` version of the package. The stable version of `keepass` from the `21.05` channel does not have this issue.

### Notify maintainers

@AndrewMorsillo
@obadz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.64, NixOS, 21.05.3248.6120ac5cd20 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(sonaxaton): `""`
 - channels(root): `"nixos-21.05.3248.6120ac5cd20, nixos-unstable-21.11pre316684.79c444b5bde"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - keepass
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138737
