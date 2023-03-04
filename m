From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linphone: call recording does not work
Date: Sat, 04 Mar 2023 19:24:35 +0000
Message-ID: <219551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219551
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

There is an option to record calls (by default), but it does not save files.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start a call, e.g. an echotest hotline

![Screenshot from 2023-03-04 20-11-10](https://user-images.githubusercontent.com/91113/222924475-bbec1a68-871b-42f5-b60e-aa388a4d1046.png)

3. Press the Record button on the top right
4. Wait a few seconds and end the call

It says a file is saved to `/home/<user>/Documents/linphone/captures`, but the directory is empty.

### Expected behavior
Saved recording.

### Additional context
I don't see an error in terminal.
```
[20:16:59:645][0x1d00ea0][Info]"Add call:" "sip:1428873e0@sipgate.de" "sip:10005@sipgate.de"
[20:16:59:936][0x1d00ea0][Info]"Start recording call:" CallModel(0x6bd8920)
[20:17:05:792][0x1d00ea0][Info]"Update (`sip:10005@sipgate.de`, `sip:1428873e0@sipgate.de`) from chat call."
[20:17:05:793][0x1d00ea0][Info]"Stop recording call:" CallModel(0x6bd8920)
[20:17:05:796][0x1d00ea0][Info]"Create notifications:" NotificationRecordingCompleted_QMLTYPE_466(0x7948ea0, name="__internalWrapper", parent=0x6d85950, geometry=0,0 0x0)
[20:17:08:864][0x1d00ea0][Info]"Removing call:" CallModel(0x6bd8920)
```
Same problem with version 5.0.8 from unstable channel. There is a new version available (5.0.12).

It works with the AppImage of the latest version.

### Notify maintainers

@jluttine

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12, NixOS, 22.11 (Raccoon), 22.11.2630.e6d5772f351`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219551
