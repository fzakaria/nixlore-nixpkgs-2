From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nerdfonts: fontconfig has some fonts registered for which the font files don't exist
Date: Tue, 09 May 2023 15:57:54 +0000
Message-ID: <230895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230895
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
$ fc-list --format "%{file}\n" | grep Nerd | xargs --delimiter="\n" ls
ls: cannot access '/home/mightyiam/.nix-profile/share/fonts/opentype/NerdFonts/OpenDyslexic Bold Nerd Font Complete Mono.otf': No such file or directory
ls: cannot access '/home/mightyiam/.nix-profile/share/fonts/opentype/NerdFonts/OpenDyslexicAlta Italic Nerd Font Complete Mono.otf': No such file or directory
ls: cannot access '/home/mightyiam/.nix-profile/share/fonts/opentype/NerdFonts/OpenDyslexic Regular Nerd Font Complete Mono.otf': No such file or directory
ls: cannot access '/home/mightyiam/.nix-profile/share/fonts/opentype/NerdFonts/OpenDyslexicAlta Bold Italic Nerd Font Complete Mono.otf': No such file or directory
ls: cannot access '/home/mightyiam/.nix-profile/share/fonts/opentype/NerdFonts/OpenDyslexic Bold Italic Nerd Font Complete Mono.otf': No such file or directory
ls: cannot access '/home/mightyiam/.nix-profile/share/fonts/opentype/NerdFonts/OpenDyslexic Italic Nerd Font Complete Mono.otf': No such file or directory
ls: cannot access '/home/mightyiam/.nix-profile/share/fonts/opentype/NerdFonts/OpenDyslexicAlta Bold Nerd Font Complete Mono.otf': No such file or directory
ls: cannot access '/home/mightyiam/.nix-profile/share/fonts/opentype/NerdFonts/OpenDyslexicAlta Regular Nerd Font Complete Mono.otf': No such file or directory
'/home/mightyiam/.nix-profile/share/fonts/opentype/NerdFonts/OpenDyslexicAlta Bold Italic Nerd Font Complete.otf'
'/home/mightyiam/.nix-profile/share/fonts/opentype/NerdFonts/OpenDyslexicAlta Bold Nerd Font Complete.otf'
'/home/mightyiam/.nix-profile/share/fonts/opentype/NerdFonts/OpenDyslexicAlta Italic Nerd Font Complete.otf'
'/home/mightyiam/.nix-profile/share/fonts/opentype/NerdFonts/OpenDyslexicAlta Regular Nerd Font Complete.otf'
'/home/mightyiam/.nix-profile/share/fonts/opentype/NerdFonts/OpenDyslexic Bold Italic Nerd Font Complete.otf'
'/home/mightyiam/.nix-profile/share/fonts/opentype/NerdFonts/OpenDyslexic Bold Nerd Font Complete.otf'
'/home/mightyiam/.nix-profile/share/fonts/opentype/NerdFonts/OpenDyslexic Italic Nerd Font Complete.otf'
'/home/mightyiam/.nix-profile/share/fonts/opentype/NerdFonts/OpenDyslexicMono Regular Nerd Font Complete Mono.otf'
'/home/mightyiam/.nix-profile/share/fonts/opentype/NerdFonts/OpenDyslexicMono Regular Nerd Font Complete.otf'
'/home/mightyiam/.nix-profile/share/fonts/opentype/NerdFonts/OpenDyslexic Regular Nerd Font Complete.otf'
'/nix/store/2qq91b4m18hci4263icklyzd0q6h8c3x-home-manager-path/share/fonts/opentype/NerdFonts/OpenDyslexicAlta Bold Italic Nerd Font Complete.otf'
'/nix/store/2qq91b4m18hci4263icklyzd0q6h8c3x-home-manager-path/share/fonts/opentype/NerdFonts/OpenDyslexicAlta Bold Nerd Font Complete.otf'
'/nix/store/2qq91b4m18hci4263icklyzd0q6h8c3x-home-manager-path/share/fonts/opentype/NerdFonts/OpenDyslexicAlta Italic Nerd Font Complete.otf'
'/nix/store/2qq91b4m18hci4263icklyzd0q6h8c3x-home-manager-path/share/fonts/opentype/NerdFonts/OpenDyslexicAlta Regular Nerd Font Complete.otf'
'/nix/store/2qq91b4m18hci4263icklyzd0q6h8c3x-home-manager-path/share/fonts/opentype/NerdFonts/OpenDyslexic Bold Italic Nerd Font Complete.otf'
'/nix/store/2qq91b4m18hci4263icklyzd0q6h8c3x-home-manager-path/share/fonts/opentype/NerdFonts/OpenDyslexic Bold Nerd Font Complete.otf'
'/nix/store/2qq91b4m18hci4263icklyzd0q6h8c3x-home-manager-path/share/fonts/opentype/NerdFonts/OpenDyslexic Italic Nerd Font Complete.otf'
'/nix/store/2qq91b4m18hci4263icklyzd0q6h8c3x-home-manager-path/share/fonts/opentype/NerdFonts/OpenDyslexicMono Regular Nerd Font Complete Mono.otf'
'/nix/store/2qq91b4m18hci4263icklyzd0q6h8c3x-home-manager-path/share/fonts/opentype/NerdFonts/OpenDyslexicMono Regular Nerd Font Complete.otf'
'/nix/store/2qq91b4m18hci4263icklyzd0q6h8c3x-home-manager-path/share/fonts/opentype/NerdFonts/OpenDyslexic Regular Nerd Font Complete.otf'
```
### Steps To Reproduce

This seems to be a result of
```nix
nerdfonts.override {fonts = ["OpenDyslexic"];}
```
### Expected behavior

Font files exist for all configured fonts.

### Additional context

I first noticed this issue a few days ago on the nixos-unstable channel.

### Notify maintainers

@doronbehar @samuelgrf @garbas @msfjarvis @dezgeg @Profpatsch

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.27, NixOS, 23.05 (Stoat), 23.05pre481752.897876e4c48`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(mightyiam): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230895
