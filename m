From: "AgathaSorceress" <AgathaSorceress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `element-desktop`: config.json is ignored
Date: Fri, 24 Mar 2023 17:42:28 +0000
Message-ID: <222924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222924
X-GitHub-Login: AgathaSorceress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Config.json is being ignored, despite other files in the same directory being read correctly.

### Steps To Reproduce
Steps to reproduce the behavior:
- Using `home-manager`:  
  1. Add this to the configuration:
  ```nix
  home-manager.users.username = {
    xdg.configFile."Element/config.json".text = ''
      {
        "showLabsSettings": true
      }'';
  };
  ```
  2. `cat ~/.config/Element/config.json` should be a symlink to a json file with the contents specified above
  3. Start `element-desktop`
  4. Observe labs settings (the large dropdown list that includes "rich text editor", "polls history", etc and not video rooms/new session manager) not being shown.
- Manual:
  1. Manually create a file called `config.json` in `~/.config/Element/`.
  2. Write these contents to the file:
  ```json
  {
    "showLabsSettings": true
  }
  ```
  3. Start `element-desktop`
  4. Observe labs settings not being shown.
- Using overlays:
  1. Add this to the configuration:
  ```nix
  nixpkgs.overlays = [
    (final: prev: {
      element-web =
        prev.element-web.override { conf = { showLabsSettings = true; }; };
    })
  ];
  ```
  2. Rebuild `element-desktop` using the overridden `element-web`
  3. Start `element-desktop`
  4. Observe labs settings not being shown.


### Expected behavior
The config.json file should affect the application settings

### Additional context
`--profile` is not being used, just the default .desktop file.
Running `element-desktop` in a terminal logs `/home/agatha/.config/Element exists: yes`
Running `strace` on `element-desktop` and grepping for `config.json` returns:
```
statx(AT_FDCWD, "/nix/store/c12hcc5l0nf8cn1nvwr7h1xf2x7qyir6-element-desktop-1.11.24/share/element/webapp/config.json", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0444,stx_size=1594, ...}) = 0
statx(AT_FDCWD, "/nix/store/fkxapwpymnzzdljcvdbfmnax31yibxyi-element-web-wrapped-1.11.24/config.json", AT_STATX_SYNC_AS_STAT|AT_SYMLINK_NOFOLLOW, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=1594, ...}) = 0
openat(AT_FDCWD, "/nix/store/fkxapwpymnzzdljcvdbfmnax31yibxyi-element-web-wrapped-1.11.24/config.json", O_RDONLY|O_CLOEXEC) = 68
statx(AT_FDCWD, "/home/agatha/.config/Element/config.json", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=3589, ...}) = 0
statx(AT_FDCWD, "/home/agatha/.config/Element/config.json", AT_STATX_SYNC_AS_STAT|AT_SYMLINK_NOFOLLOW, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFLNK|0777, stx_size=90, ...}) = 0
statx(AT_FDCWD, "/home/agatha/.config/Element/config.json", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=3589, ...}) = 0
readlink("/home/agatha/.config/Element/config.json", "/nix/store/8cs4jvl7qfzy9kjc0cnn1"..., 4096) = 90
statx(AT_FDCWD, "/nix/store/8cs4jvl7qfzy9kjc0cnn1kmwrns17g4y-home-manager-files/.config/Element/config.json", AT_STATX_SYNC_AS_STAT|AT_SYMLINK_NOFOLLOW, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFLNK|0777, stx_size=65, ...}) = 0
statx(AT_FDCWD, "/nix/store/8cs4jvl7qfzy9kjc0cnn1kmwrns17g4y-home-manager-files/.config/Element/config.json", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=3589, ...}) = 0
readlink("/nix/store/8cs4jvl7qfzy9kjc0cnn1kmwrns17g4y-home-manager-files/.config/Element/config.json", "/nix/store/ipjch3r7x13axib40rf7y"..., 4096) = 65
```
I have verified that this is not an Element issue and not an invalid `config.json`. Outside of NixOS, I also tried reproducing this on an Arch desktop with Nix installed. The Arch package for `element-desktop` `1.11.24` reads the config file correctly, while running `nix run nixpkgs#element-desktop` on the same system successfully opens the nixpkgs version of element-desktop (also `1.11.24`) and loads up my existing logged-in session in ~/.config/Element, but ignores the same `config.json` file.

### Notify maintainers

@Ma27 
@fadenb 
@mguentner 
@Ekleog 
@Ralith 
@dali99 
@sumnerevans 

### Metadata
Output of `nix-shell -p nix-info --run "nix-info -m"`

NixOS laptop:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.97, NixOS, 22.11 (Raccoon), 22.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Arch desktop:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.7-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - channels(agatha): `"nixpkgs-22.11"`
 - nixpkgs: `/home/agatha/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222924
