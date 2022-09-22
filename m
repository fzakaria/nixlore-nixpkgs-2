From: "scintill" <scintill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nextcloud fails code integrity check
Date: Thu, 22 Sep 2022 07:58:58 +0000
Message-ID: <192400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192400
X-GitHub-Login: scintill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Nextcloud instance fails Nextcloud's internal code integrity check. This produces a warning in Nextcloud's admin area.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable nextcloud 24. E.g. `services.nextcloud = { enable = true; package = pkgs.nextcloud24; }`
2. Browse to the URL `/settings/admin/overview` on your nextcloud server.
3. You should see the red warning `Some files have not passed the integrity check. Further information on how to resolve this issue can be found in the documentation.`

### Screenshot
![image](https://user-images.githubusercontent.com/848492/191690443-1a97ddb3-6332-4775-bdee-756657b20217.png)

### Expected behavior
The warning should not appear; the integrity check should pass.

### Additional context
I believe this is caused by the patch in #190646.

### Notify maintainers
@schneefux @bachp @globin @ma27

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.68, NixOS, 22.05 (Quokka), 22.05.3167.e64df9c5c8f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(scintill): `""`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192400
