From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DejaVu fonts take priority on Noto Color Emoji
Date: Tue, 10 May 2022 23:15:52 +0000
Message-ID: <172412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172412
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The DejaVu fonts seem to contain emojis and take priority on Noto Color Emoji:
```console
$ fc-match -s monospace
NotoSansMono-Regular.ttf: "Noto Sans Mono" "Regular"
DejaVuSans.ttf: "DejaVu Sans" "Book"
NotoSansArmenian-Regular.ttf: "Noto Sans Armenian" "Regular"
<-- TRUNCATED -->
NotoSerifTangut-Regular.ttf: "Noto Serif Tangut" "Regular"
Arimo-Regular.ttf: "Arimo" "Regular"
Tinos-Regular.ttf: "Tinos" "Regular"
NotoEmoji-Regular.ttf: "Noto Emoji" "Regular"
NotoSansTaiTham-Regular.ttf: "Noto Sans Tai Tham" "Regular"
<-- TRUNCATED -->
NotoSerifDogra-Regular.ttf: "Noto Serif Dogra" "Regular"
NotoSansAdlam-Bold.ttf: "Noto Sans Adlam" "Bold"
NotoColorEmoji.ttf: "Noto Color Emoji" "Regular"
```
I have removed the default fonts to try to work around it, but `dejavu_fonts.minimal` is still there as it seems to come with `fontconfig`:

https://github.com/NixOS/nixpkgs/blob/3c5ae9be1f18c790ea890ef8decbd0946c0b4c04/pkgs/development/libraries/fontconfig/default.nix#L61

### Steps To Reproduce

1. Example font config:
```nix
{
  fonts.fontconfig = {
    defaultFonts = {
      emoji = [ "Noto Color Emoji" ];
      monospace = [ "Noto Sans Mono" ];
      sansSerif = [ "Noto Sans" ];
      serif = [ "Noto Serif" ];
    };
  };
  fonts.enableDefaultFonts = false;
  fonts.fonts = with pkgs; [
    noto-fonts
    noto-fonts-emoji
  ];
}
```
2. Get a family fonts list: `fc-match -s monospace`

### Expected behavior

Only emojis from Noto Color Emoji should be displayed

### Screenshots

![image](https://user-images.githubusercontent.com/32458727/167737616-9a41f4ab-553e-4508-a31e-dcfdf40092af.png)

### Additional context

I noticed that while using Alacritty, the loaded fonts can be observed with verbosity (`alacritty -vvv`), for example launch it and paste an emoji into it:
```
[2022-05-10 16:08:33.970465199] [TRACE] [crossfont] Got font path="/nix/store/g0miv1zxd0cffl4vs3f1rikjwcmydsdg-dejavu-fonts-minimal-2.37/share/fonts/truetype/DejaVuSans.ttf", index=0
[2022-05-10 16:08:33.970589851] [DEBUG] [crossfont] Loaded Face Face { ft_face: Font Face: Book, load_flags: NO_BITMAP | TARGET_LIGHT, render_mode: "Lcd", lcd_filter: 1 }
```
For now, I work around it by adding the `emoji` family to the other preferred font families:
```nix
{
  fonts.fontconfig = {
    defaultFonts = {
      emoji = [ "Noto Color Emoji" ];
      monospace = [
        "Noto Sans Mono"
        "emoji"
      ];
      sansSerif = [
        "Noto Sans"
        "emoji"
      ];
      serif = [
        "Noto Serif"
        "emoji"
      ];
    };
  };
}
```### Notify maintainers

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.113, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.337422.3c5ae9be1f1, nixos-hardware, nixos-unstable-22.05pre375061.c777cdf5c56"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172412
