From: "badcold" <badcold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Transmission: transmission-remote --move gives "Read-only file system" error
Date: Tue, 23 Aug 2022 17:38:30 +0000
Message-ID: <188059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188059
X-GitHub-Login: badcold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
transmission-daemon is not allowed to move files in any directory outside of the ones that are explicitly set in the configuration:
services.transmission.settings.incomplete-dir
services.transmission.settings.download-dir
(I suspect also watch-dir but I haven't tried)

Example, even though the transmission user is allowed to write in "/mnt/nas/transmission/arm", "transmission-remote -t 19 --move /mnt/nas/transmission/arm/" respond "success" but nothing happens and the following can be found in journalctl:
```
Aug 23 14:51:35 nixos transmission-daemon[96395]: [2022-08-23 14:51:35.972] Couldn't create "/mnt/nas/transmission/arm/": Read-only file system (/build/source/libtransmission/file-posix.c:243)
Aug 23 14:51:35 nixos transmission-daemon[96395]: [2022-08-23 14:51:35.972] 2022-04-04-raspios-bullseye-armhf-lite.img.xz moving "/mnt/nas/transmission/incomplete//2022-04-04-raspios-bullseye-armhf-lite.img.xz" to "/mnt/nas/transmission/arm//2022-04-04-raspios-bullseye-armhf-lite.img.xz" (/build/source/libtransmission/torrent.c:3294)
Aug 23 14:51:35 nixos transmission-daemon[96395]: [2022-08-23 14:51:35.972] Couldn't create "/mnt/nas/transmission/arm": Read-only file system (/build/source/libtransmission/file-posix.c:243)
Aug 23 14:51:35 nixos transmission-daemon[96395]: [2022-08-23 14:51:35.972] 2022-04-04-raspios-bullseye-armhf-lite.img.xz error moving "/mnt/nas/transmission/incomplete//2022-04-04-raspios-bullseye-armhf-lite.img.xz" to "/mnt/nas/transmission/arm//2022-04-04-raspios-bullseye-armhf-lite.img.xz": Unable to create directory for new file: Read-only file system (/build/source/libtransmission/torrent.c:3299)
```


### Additional context
Since moving back and forth between incomplete-dir and download-dir does works I tried a few things :
- moving to subdirectories of download-dir
- moving to services.transmission.home
- setting services.transmission.downloadDirPermissions to 777
- removing services.transmission.downloadDirPermissions and adding a system.activationScripts.transmission-daemon configuration that mimicks what I found in transmission.nix, adding extra folders

None of the above changed the outcome.

### Notify maintainers
@ju1m 


### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.55, NixOS, 22.05 (Quokka), 22.05.2351.e4c9d950a3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(nuc): `"home-manager-22.05.tar.gz, nixos-22.05"`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188059
