From: "seandheath" <seandheath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jellyfin: NVENC ffmpeg fails when called by jellyfin but works as user
Date: Mon, 11 Oct 2021 22:27:45 +0000
Message-ID: <141298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141298
X-GitHub-Login: seandheath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Enabled Nvidia NVENC on Jellyfin. The transcoding command works when run as a user but Jellyfin logs show an error `no CUDA-capable device is detected`

### Steps to reproduce
1. Enable Nvidia NVENC on Jellyfin in settings > admin dashboard > playback
2. Play movie through web client
3. Look at ffmpeg log and see that it fails because `no CUDA-capable device is detected`
4. Copy the ffmpeg command from near the top of the log file
5. Run the ffmpeg command using `sudo -u jellyfin <command>`
6. ffmpeg command appears to work correctly

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.71, NixOS, 21.05.3740.ce7a1190a0f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.3740.ce7a1190a0f"`
 - channels(user): `"home-manager-21.05, nixgl, nixos-unstable-21.11pre322215.9bf75dd50b7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141298
