From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anki-bin: input methods do not work
Date: Tue, 30 Nov 2021 08:18:38 +0000
Message-ID: <147989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147989
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Neither fcitx, fcitx5, nor ibus work with Anki (at least on xfce), despite working with other applications.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add the following to `/etc/nixos/configuration.nix`:

```
  services.xserver.displayManager = {
    sddm.enable = true;
    defaultSession = "xfce";
  };
  i18n = {
    defaultLocale = "en_US.UTF-8";
    inputMethod = {
      enabled = "fcitx5";
      fcitx5.addons = with pkgs; [ fcitx5-with-addons fcitx5-chinese-addons ];
    };
  };
```
2. Install anki-bin package in user profile.
3. Start xfce. Confirm fcitx5 is running.
4. Start Anki
5. Start typing in a typed-answer field.

### Expected behavior
fcitx5 input method is used, allowing me to type Chinese characters.


### Additional context
`buildFHSUserEnv` may be responsible - perhaps a Qt5 library from the system needs to be present? Not really sure how FHS services interact with IMEs.

I've tried setting both `QT_IM_MODULE=fcitx` and `QT_IM_MODULE=ibus` (since fcitx5 should have an ibus compatibility layer) without any effect.

### Notify maintainers
@Atemu 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.05.4394.2553aee74fe (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(rmi1): `"nixos-22.05pre333986.73369f8d086, nixpkgs-22.05pre333986.73369f8d086"`
 - channels(root): `"nixos-21.05.4394.2553aee74fe, nixos-unstable-21.11pre327669.b67e752c29f"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147989
