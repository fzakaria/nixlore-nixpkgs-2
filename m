From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sushi can't show videos
Date: Tue, 09 Jun 2020 13:19:47 +0000
Message-ID: <89922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89922
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I try to preview videos like .mp4 or webm in Nautilus using Sushi, it says "Your GStreamer installation is missing a plug-in".

**To Reproduce**
Steps to reproduce the behavior:
1. run NixOS with Gnome3 desktop
2. Press space on a video file in Nautilus

**Additional context**
It's possible that there's some configuration in my homedir that makes it break, since I have the same homedir that I had under other Linux installs, not sure how to find it however.

`jourmalctl` outputs
```
Jun 09 15:15:21 wmertens-nixos .org.gnome.Naut[19899]: gst_object_unref: assertion 'object != NULL' failed
Jun 09 15:15:21 wmertens-nixos .org.gnome.Naut[19899]: g_object_get: assertion 'G_IS_OBJECT (object)' failed
Jun 09 15:15:21 wmertens-nixos .org.gnome.Naut[19899]: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
Jun 09 15:15:21 wmertens-nixos .org.gnome.Naut[19899]: gst_object_unref: assertion 'object != NULL' failed
Jun 09 15:15:21 wmertens-nixos .org.gnome.Naut[19899]: Your GStreamer installation is missing a plug-in.
```


**Notify maintainers**
@jtojnar maybe?

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.13, NixOS, 20.09pre226107.62e866e4fd6 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(wmertens): `"home-manager, nixpkgs-20.09pre228384.c27e54de99d"`
 - channels(root): `"nixos-20.09pre228622.029a5de0839, nixos-hardware, nixpkgs-20.09pre226107.62e866e4fd6"`
 - nixpkgs: `/home/wmertens/.nix-defexpr/channels/nixpkgs`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: sushi
# a list of nixos modules affected by the problem
module: sushi
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89922
