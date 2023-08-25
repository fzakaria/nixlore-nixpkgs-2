From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fcitx5: Incorrect tray icons
Date: Fri, 25 Aug 2023 07:41:31 +0000
Message-ID: <251316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251316
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Fcitx5 is displaying incorrect tray icons. 

On the first startup (e.g. after restarting the `fcitx5` daemon), it will display a blank icon.

After focusing on an input field, it will display the current input method's icons, but not the one set for my system. I'm not really sure where the icons come from, but they don't even match with the default ones supplied by the repository: https://github.com/fcitx/mozc/tree/fcitx/src/data/images/unix

### Steps To Reproduce
With a home-manager configuration:
```nix
i18n.inputMethod = {
  enabled = "fcitx5";
  fcitx5.addons = with pkgs; [ fcitx5-mozc ];
};
```
This will install `with pkgs; fcitx5-with-addons.override { addons = [ fcitx5-mozc ] }`.


### Expected behavior
The correct icons should be displayed.

### Screenshots

On the first startup (blank icon):

![image](https://github.com/NixOS/nixpkgs/assets/72612857/4f4ed205-336a-4108-9c58-6619b5114c44)

After focusing on an input field (non-matching icon):

![image](https://github.com/NixOS/nixpkgs/assets/72612857/6a5718f1-0e78-425f-879e-35592bc80adc)


### Additional context
I tried putting additional `XDG_DATA_DIRS` paths in the wrapper:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/inputmethods/fcitx5/with-addons.nix

Like this:

```nix
wrapProgram $out/bin/fcitx5 \
  --prefix FCITX_ADDON_DIRS : "$out/lib/fcitx5" \
  --suffix XDG_DATA_DIRS : "${papirus-icon-theme}/share:$out/share" \
```

But it didn't work.

### Notify maintainers
@poscat0x04 @berberman @govanify

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.45, NixOS, 23.11 (Tapir), 23.11.20230812.31a86dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/19baybfi9l7bgvpl2zbp6ivngmakc4h3-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251316
