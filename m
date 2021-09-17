From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdenlive cannot import videos anymore (missing libavformat)
Date: Fri, 17 Sep 2021 14:03:17 +0000
Message-ID: <138283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138283
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When trying to add a video to a kdenlive project, it fails with an error message.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start kdenlive in the console. It says:
  ```
  mlt_repository_init: failed to dlopen /nix/store/hyvz5vk8q9gggk577gr9jcdx875c9fck-mlt-6.24.0/lib/mlt/libmltavformat.so
  (/nix/store/dykpx47ifizhqibhzh7nhjn3kzhsr0fb-ffmpeg-4.4/lib/libavdevice.so.58: undefined symbol: drmModeFreeFB2)
  ```
2. Click on the button to add a new video file. There is an error message saying that the file cannot be added.
3. Click on Settings -> Configuration Assistant. It complains that an MLT module is missing, libavformat (ffmpeg).


### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.77, NixOS, 21.03pre252083.2deeb58f494 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"home-manager, musnix, nixos-21.05pre276379.266dc8c3d05, nixos-hardware"`
 - channels(turion): `"nixpkgs-21.11pre297902.e8597594274, home-manager"`
 - nixpkgs: `/home/turion/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - kdenlive
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138283
