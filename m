From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lemmy 0.17.4 is out and update.sh is malfunctioning
Date: Wed, 14 Jun 2023 09:42:27 +0000
Message-ID: <237717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237717
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Lemmy update.sh produces:

```
❯  cat pin.json
{
  "version": "0.17.4",
  "serverSha256": "sha256-lF5/Y8VAM0NGJDKcfvKQWRg4zQ2gCvNhVQLNmuUjdg8=",
  "serverCargoSha256": "      . 205052 exec nix-build -A lemmy-server",
  "uiSha256": "sha256-g72EQOYHtBZ3vCu8aSmoPILuOJ8yiC4W7nDOtmFqK0o=",
  "uiYarnDepsSha256": "      . 205057 exec nix-build -A lemmy-ui"
}
```
Please see the entries: serverCargoSha256 and uiYarnDepsSha256

### Steps To Reproduce
Steps to reproduce the behavior:
1. cd to .../nixpkgs/pkgs/servers/web-apps/lemmy
2. run ./update.sh and it does succeed (exits with 0)

### Expected behavior
To fill pin.json with hash values.

### Notify maintainers

@happysalada @billewanick 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.5, NixOS, 23.11 (Tapir), 23.11.20230609.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/matejc/workarea/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237717
