From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: botamusique: too strict systemd hardening
Date: Mon, 12 Dec 2022 01:46:47 +0000
Message-ID: <205702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205702
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I couldn't use botamusique because it's default SystemCallFilter is too strict: it prevents yt-dlp from running ffmpeg:
```
yt_dlp.utils.DownloadError: ERROR: Preprocessing: ffmpeg not found. Please install or provide the path using --ffmpeg-location
```
Disabling SystemCallFilter solves this issue, although a proper fix should be implemented.
```
  systemd.services.botamusique = {                                                                                               
    serviceConfig = {                                                                                                            
      SystemCallFilter = lib.mkForce [ ];                                                                                        
    };                                                                                                                           
  };
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. configure botamusique with minimal config
2. add a youtube video
3. bot can't reproduce music

### Expected behavior
Bot should reproduce audio from youtube videos via yt-dlp.

### Notify maintainers

@mweinelt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.80-hardened1, NixOS, 22.11 (Raccoon), 22.11.839.9c5e57f38db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205702
