From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sushi only plays audio when previewing video files
Date: Sat, 23 Jul 2022 06:15:48 +0000
Message-ID: <182542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182542
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When previewing a video file, Sushi only plays audio and displays a broken image.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Select a video file in GNOME Files
2. Press `<Space>`

### Expected behavior
Sushi should play the video.

### Screenshots
![图片](https://user-images.githubusercontent.com/12882091/180592641-f8218742-d2ff-4474-99c5-a2ecbe32b37b.png)

### Additional context
Tried the following workaround, but it doesn't seem to help.
```nix
{
  nixpkgs.config.packageOverrides = pkgs: {
      gnome = pkgs.gnome.overrideScope' (gself: gsuper: {
        sushi = gsuper.sushi.overrideAttrs (oldAttrs: rec {
          buildInputs = oldAttrs.buildInputs ++ [
            pkgs.gst_all_1.gst-libav
          ];
        });
      });
  };
}
```
### Notify maintainers

@jtojnar @bobby285271

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.55, NixOS, 22.11 (Raccoon), 22.11pre393241.a65b5b3f550`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(yes): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182542
