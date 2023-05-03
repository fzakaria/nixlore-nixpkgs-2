From: "repomansez" <repomansez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PANGO - Some fonts don't work on nixos 22.11
Date: Wed, 03 May 2023 03:29:15 +0000
Message-ID: <229585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229585
X-GitHub-Login: repomansez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I was using nixos unstable and decided to downgrade to stable. After I did that, some of my fonts (Mononoki and Monocraft specifically) stopped working, and I had various error messages. Getting the fonts from nixpkgs unstable fixes the problem.
I have ran fc-cache.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use nixpkgs 22.11
2. Install the mononoki or monocraft font
3. Try to use it anywhere
4. Get coredump or squares

### Expected behavior
Fonts showing up

### Screenshots
![image](https://user-images.githubusercontent.com/62445306/235827493-e99e0250-a4ea-4866-bd26-eaf588ef3e94.png)


### Additional context
Here's the log waybar gives me:
```console
(waybar:408278): Pango-WARNING **: 00:22:42.105: failed to create cairo scaled font, expect ugly output. the offending font is 'mononoki 10.5'
(waybar:408278): Pango-WARNING **: 00:22:42.105: font_face status is: file not found
(waybar:408278): Pango-WARNING **: 00:22:42.105: scaled_font status is: file not found
(waybar:408278): Pango-WARNING **: 00:22:42.106: failed to create cairo scaled font, expect ugly output. the offending font is 'mononoki 10.5'
(waybar:408278): Pango-WARNING **: 00:22:42.106: font_face status is: file not found
(waybar:408278): Pango-WARNING **: 00:22:42.106: scaled_font status is: file not found
```
Foot is even more dramatic, it coredumps:
```console
info: fcft.c:377: fontconfig: 2.14.0, freetype: 2.12.1, harfbuzz: 5.2.0, utf8proc: 2.8.0 (Unicode 15.0.0)
 err: fcft.c:590: /home/mewi/.nix-profile/share/fonts/mononoki/mononoki-Regular.otf: failed to create FreeType face; cannot open resource
free(): double free detected in tcache 2
Aborted (core dumped)
```

### Notify maintainers
@vcunat 
@jtojnar 
@r-ryantm 
@zhaofengli 

### Metadata


```console
  /nix/store/0jmdsgfnd6aakxdr0sl5l7zzfs59hdrw-stdenv-linux
copying path '/nix/store/0jmdsgfnd6aakxdr0sl5l7zzfs59hdrw-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.109, NixOS, 22.11 (Raccoon), 22.11.20230502.5dab649`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager, nixos, nixos-stable-22.11"`
 - nixpkgs: `/nix/store/8xnbg05rsrqpqsj5y2g7jf4vam8akkji-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229585
