From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Audio seems to be disabled by default in Tor Browser
Date: Fri, 17 Jul 2020 00:18:38 +0000
Message-ID: <93316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93316
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
With default settings, sound won't play in the stable repository Tor Browser. I managed to get it working: for some reason, `nixos/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix` says this:
```
, audioSupport ? mediaSupport
, pulseaudioSupport ? false
, libpulseaudio
, apulse

# Media support (implies audio support)
, mediaSupport ? false
, ffmpeg
```

I am still new to Nix so I am not sure what it should say, but it can't be right since this piece in `.conf/nixpkgs/config.nix` got it working:

```
packageOverrides = pkgs: rec {
      tor-browser-pulse = pkgs.tor-browser-bundle-bin.override
      {  mediaSupport = true;
         pulseaudioSupport = true;
      };
   };
```

(after `nix-env -e tor-browser-bundle-bin; nix-env -iA nixos.tor-browser-pulse` of course)

**To Reproduce**
Steps to reproduce the behavior:
1. Put `hardware.pulseaudio.enabled = true` to your system configuration but leave ALSA disabled
2. Install `nixos.tor-browser-package-bundle`
3. Try to do anything that requires sound in the browser.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.44, NixOS, 20.03.2107.70717a337f7 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels: `"nixpkgs-20.09pre234797.206dc0cfacd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: tor-browser-bundle-bin
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93316
