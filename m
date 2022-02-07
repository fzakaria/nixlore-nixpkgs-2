From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `programs.chromium.extensions` should apply to `pkgs.ungoogled-chromium`
Date: Mon, 07 Feb 2022 08:13:28 +0000
Message-ID: <158449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158449
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable Chromium with an extension:

   ```nix
   programs.chromium = {
     enable = true;
     extensions = [
       "cjpalhdlnbpafiamejdnhcphjbkeiagm" # ublock origin
     ];
   };
   ```
2. Add `pkgs.ungoogled-chromium` to `environment.systemPackages`
3. `nixos-rebuild switch`
4. Run Chromium
5. Go to `chrome://extensions/`

### Expected behavior

The uBlock Origin extension should be listed.

### Additional context

Someone described a [hacky workaround](https://discourse.nixos.org/t/howto-kinda-declaratively-install-extensions-for-ungoogled-chromium/13376) elsewhere, but I'm not sure that's a good idea.

### Notify maintainers

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.96, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335807.df4f1f7cc3f, home-manager-21.05"`
 - channels(victor): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158449
