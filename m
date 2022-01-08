From: "johkneisl" <johkneisl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dolphin file manager doesn't create PDF and DJVU thumbnails
Date: Sat, 08 Jan 2022 10:32:39 +0000
Message-ID: <153983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153983
X-GitHub-Login: johkneisl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
KDE's file manager Dolphin doesn't create thumbnails of PDF files, despite being configured to do so and libsForQt5.kdegraphics-thumbnailers being installed. Thumbnails for images, videos, directories, and text files are created as expected.

### Steps To Reproduce
1. Install Dolphin and kdegraphics-thumbnailer on NixOS
2. Open Dolphin -> Configure Dolphin... -> Previews -> Select "PostScript, PDF and DVI Files" and "DjVu Files".
Set "No Limit" for previews and save.
3. Open Dolphin, set View -> Show Previews.

### Expected behavior
Thumbnails of PDF files are created.

### Screenshots
If applicable, add screenshots to help explain your problem.
![image](https://user-images.githubusercontent.com/97337894/148640681-eded3f4f-9f42-4e25-b176-c4b8d67d95fe.png)


### Additional context
When I create a new user on my system, I can reproduce the problem.
PDF thumbnails can be created with either Nautilus+evince installed or Thunar+Tumbler installed.
Those thumbnails are not picked up by Dolphin, but by some other apps, such as index-fm.
Potentially relevant entry in the systemd journal:
    krunner[19796]: kf.kio.slaves.thumbnail.djvu: QProcess::FailedToStart ""
Installing several further KDE packages, following a working configuration by another user [here](https://gitlab.com/liketechnik/nixos-files/-/blob/master/profiles/graphical/default.nix#L27) doesn't resolve the problem. 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.89, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-22.05pre343944.ff377a78794"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153983
