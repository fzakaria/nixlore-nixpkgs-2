From: "ptman" <ptman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem running Publii AppImage using appimage-run
Date: Mon, 23 Nov 2020 08:34:37 +0000
Message-ID: <104376.c732010940@nixpkgs.nixlore.dev>
In-Reply-To: <104376@nixpkgs.nixlore.dev>
References: <104376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104376#issuecomment-732010940
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Much better, thank you. I'm quite new to nixos. I added the following to `~/.config/nixpkgs/config.nix`:

```nix
  packageOverrides = pkgs: with pkgs; rec {
    appimage-run = pkgs.appimage-run.override {
      extraPkgs = p: [ p.gnome3.libsecret ];
    };
  };
```

And now publii starts, but crashes on opening a save dialog. Also the preview feature doesn't seem to do anything. The crash output is:

```
Publii-0.37.3.AppImage installed in /home/ptman/.cache/appimage-run/895e7901ce59ba1227fed2ca34e127da994e2973b24018876431efc08b971101
The window-config.json file will be created
The app-config.json file will be created
(electron) The default value of app.allowRendererProcessReuse is deprecated, it is currently "false".  It will change to be "true" in Electron 9.  For more information please check https://github.com/electron/electron/issues/18397
(!) Unable to set spellchecker to use selected language - null
(!) Unable to set spellchecker to use selected language - null

(Publii:20368): GLib-GIO-ERROR **: 10:31:42.539: No GSettings schemas are installed on the system
zsh: trace trap (core dumped)  appimage-run Publii-0.37.3.AppImage
```
