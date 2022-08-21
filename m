From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: System-wide GStreamer installation lacks access to basic plugins
Date: Sun, 21 Aug 2022 16:37:28 +0000
Message-ID: <187765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187765
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Gstreamer (via gst-launch) runs fine, with the exception that the _capsfilter_ is missing: 

For example: 
`gst-launch-1.0 alsasrc device=merged_mono !     audioconvert !    audioresample ! alsasink device=hw:1`
runs just fine, while 
`gst-launch-1.0 alsasrc device=merged_mono !     audioconvert !    audioresample ! capsfilter caps=audio/x-raw, rate=16000, channels=1, format=S16LE ! alsasink device=hw:1`
says, `WARNING: erroneous pipeline: no element "capsfilter"`

Also  gst-inspect does not list the filter

```
[moritz@monix:~]$ gst-inspect-1.0  | grep caps
autoconvert:  autoconvert: Select converter based on caps
autoconvert:  autovideoconvert: Select color space converter based on caps
debug:  capssetter: CapsSetter
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install gstreamer via environment.systemPackages (gst_all_1.gstreamer gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good gst_all_1.gst-plugins-ugly  gst_all_1.gst-plugins-bad)
2. Run gstreamer (gst-launch and gst-inspect) as indicated above

### Expected behavior
The plugin should be available and functional

### Additional context
Tested this on aarch64 platform (Raspberry Pi 4) and on ordinary x86_64

### Notify maintainers
@ttuegel @matthewbauer

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.32, NixOS, 22.05 (Quokka), 22.05pre372961.e10da1c7f54`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(moritz): `""`
 - channels(root): `"nixos, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187765
