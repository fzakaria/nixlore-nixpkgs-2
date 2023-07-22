From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop-1.11.33 crashes on startup with Wayland
Date: Sat, 22 Jul 2023 01:43:03 +0000
Message-ID: <238416.c1646373750@nixpkgs.nixlore.dev>
In-Reply-To: <238416@nixpkgs.nixlore.dev>
References: <238416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238416#issuecomment-1646373750
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experience report for 1.11.35:

| Driver | Compositor | Is `NIXOS_OZONE_WL=1` set? | Was `--use-gl=desktop` passed? | Does it work? |
|-|-|-|-|-|
| NVIDIA | KDE | Yes | No | No, window refuses to open |
| NVIDIA | KDE | Yes | Yes | No, window refuses to open |
| NVIDIA | KDE | No | No | No, window opens but renders a black screen |
| NVIDIA | KDE | No | Yes | Yes |
| amdgpu | Hyprland | Yes | No | No, a transparent window pops open and immediately closes, or a window pops up and things are drawn but interacting with the window in any way kills it |
| amdgpu | Hyprland | Yes | Yes | No, window refuses to open |
| amdgpu | Hyprland | No | No | Yes |
| amdgpu | Hyprland | No | Yes | Yes |
| i915 | Hyprland | Yes | No | No, a transparent window pops open and immediately closes, or a window pops up and things are drawn but interacting with the window in any way kills it |
| i915 | Hyprland | Yes | Yes | No, window refuses to open |
| i915 | Hyprland | No | No | Yes |
| i915 | Hyprland | No | Yes | Yes |

stdout/stderr logs:

[nvidia-no-no.txt](https://github.com/NixOS/nixpkgs/files/12135389/nvidia-no-no.txt)
[nvidia-no-yes.txt](https://github.com/NixOS/nixpkgs/files/12135390/nvidia-no-yes.txt)
[nvidia-yes-no.txt](https://github.com/NixOS/nixpkgs/files/12135391/nvidia-yes-no.txt)
[nvidia-yes-yes.txt](https://github.com/NixOS/nixpkgs/files/12135392/nvidia-yes-yes.txt)

[amdgpu-no-no.txt](https://github.com/NixOS/nixpkgs/files/12135397/amdgpu-no-no.txt)
[amdgpu-no-yes.txt](https://github.com/NixOS/nixpkgs/files/12135398/amdgpu-no-yes.txt)
[amdgpu-yes-no.txt](https://github.com/NixOS/nixpkgs/files/12135399/amdgpu-yes-no.txt)
[amdgpu-yes-yes.txt](https://github.com/NixOS/nixpkgs/files/12135400/amdgpu-yes-yes.txt)

The i915 logs are identical to the amdgpu logs so there's no reason to upload those.

Disclaimer: I have no idea what `--use-gl=desktop` actually does or why it works. It even seems like this is supposed to be the default behavior, if I'm reading this correctly: <https://source.chromium.org/chromium/chromium/src/+/main:ui/gl/gl_switches.cc;l=100-101;drc=8bca1335dc7993df8e44307816092f9f9d25d4aa>.

Note: If you're looking at this and thinking "but I don't see my compositor on the list, what do I do!?", the answer is the compositor is most likely irrelevant and all you need to focus on is the GPU driver. I only included it in the unlikely event that it does matter.
