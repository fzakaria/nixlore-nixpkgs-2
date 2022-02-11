From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice-qt-7.2.5.2 does not export GSettings correctly
Date: Fri, 11 Feb 2022 09:43:27 +0000
Message-ID: <159193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159193
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When building a new home-manager configuration, the `user-environment` derivation errors, probably because because `GSETTINGS_SCHEMAS_PATH` doesn't seem to be correctly exported, or something like that? Note the `sharegsettings-schemas` instead of `share/gsettings-schemas`, which does exist. `libreoffice` does work after this, though.
```
building '/nix/store/1jp50wd9482jnpppkcl8ijarv4iwbw8b-libreoffice-7.2.5.2.drv'...
building '/nix/store/sb2h9slpp82rklfw2jz9qhjyvalm17xb-home-manager-path.drv'...
created 14218 symlinks in user environment
building '/nix/store/4kq4ykzj0q37n3ssw2c8195pl890si66-activation-script.drv'...
building '/nix/store/rf6794dq6ck9yn81h1sz6kfxkbwngdp4-home-manager-generation.drv'...
/nix/store/xv54i7blis8gyg6g5165dgwjsr1bddml-home-manager-generation
Starting Home Manager activation
Activating checkFilesChanged
Activating checkLinkTargets
Activating writeBoundary
Activating installPackages
replacing old 'home-manager-path'
installing 'home-manager-path'
building '/nix/store/54csm22i7hg0prlgpc9y0zmmkzlw2bp5-user-environment.drv'...
error: getting status of '/nix/store/wpqbf95pn25nghxpbprpb10s4xhbc0dl-libreoffice-7.2.5.2/sharegsettings-schemas': No such file or directory
error: builder for '/nix/store/54csm22i7hg0prlgpc9y0zmmkzlw2bp5-user-environment.drv' failed with exit code 1;
       last 1 log lines:
       > error: getting status of '/nix/store/wpqbf95pn25nghxpbprpb10s4xhbc0dl-libreoffice-7.2.5.2/sharegsettings-schemas': No such file or directory
```

### Steps To Reproduce
Add `libreoffice-qt` to hm's `home.packages` on KDE Plasma and `nixos-unstable`.

### Additional context
#142014
[#149812](https://github.com/NixOS/nixpkgs/issues/149812#issuecomment-1004383128)

### Notify maintainers
@7c6f434c @jtojnar

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.98, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixos, nixos-hardware"`
 - channels(inty): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

My `libreoffice` is an overlay, but this doesn't seem like this should matter:
```nix
self: super: {
  libreoffice-args = super.libreoffice-args // {
    python3 = super.python39.withPackages(ps: with ps; [ pygments ]);
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159193
