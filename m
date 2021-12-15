From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No longer able to download Nvidia Video Codec SDK
Date: Wed, 15 Dec 2021 11:12:04 +0000
Message-ID: <150830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150830
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Nvidia Video Codec SDK seems to be no longer available freely for download.
Since the package just curls the download URL, trying to install fails with a download error.
```
> trying https://developer.nvidia.com/video-sdk-601
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> curl: (22) The requested URL returned error: 404
> error: cannot download nvidia_video_sdk_6.0.1.zip from any mirror
```
### Steps To Reproduce
Steps to reproduce the behavior:

`nix-env -iA nixos.nvidia-video-sdk`
or
`curl https://developer.nvidia.com/video-sdk-601`

### Expected behavior
Download, unpack and install the Video SDK. The SDK is needed for NVENC encoding in OBS.

### Additional context
Apparently the Video Codec SDK 11.1 can be downloaded [here](https://developer.nvidia.com/nvidia-video-codec-sdk/download) but one needs to sign up for Nvidias developer program. Documentation can be found [here](https://docs.nvidia.com/video-technologies/video-codec-sdk/release-notes/index.html).

### Notify maintainers

Pinging @viric as no maintainers are set and they added the package.
Pinging @codyopel as maintainer of effected module ffmpeg-full.

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.7, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(...): `"nixos-21.11.334247.573095944e7, unstable-22.05pre338503.2c2a09678ce"`
 - nixpkgs: `/nix/store/g5bl53zqkkc6pcr6izsbrhcs1fjkxdhd-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nvidia-video-sdk
# a list of nixos modules affected by the problem
module: ffmpeg-full
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150830
