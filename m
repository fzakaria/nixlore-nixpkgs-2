From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: olaris-server is missing ffmpeg dependency.
Date: Mon, 26 Dec 2022 21:31:39 +0000
Message-ID: <207877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207877
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Olaris server requires ffmpeg to be available and raises an error when it can't be found:

```
INFO[0332] Starting ffprobe with args [ffprobe -show_data -show_format -show_streams file:///mnt/media/some-video.avi -print_format json -v quiet]
INFO[0332] scanning file                                 filepath="/mnt/media/some-video.avi"
DEBU[0332] received error while opening file for stream inspection  error="Failed to probe with ffmpeg: exec: \"ffprobe\": executable file not found in $PATH"
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run olaris-server
2. Add a library.

### Expected behavior

The software runs correctly.

### Additional context

There are two main ways to fix this:

1. Patch the software to use the full path to the ffmpeg dependency (ideally upstream).
2. Wrap the program to add ffmpeg to its path.

### Notify maintainers
@urandom2 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0, NixOS, 23.05 (Stoat), 23.05pre436728.652e92b8064`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(kevincox): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207877
