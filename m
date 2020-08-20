From: "chekoopa" <chekoopa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vivaldi crashes on startup when Widevine is enabled
Date: Thu, 20 Aug 2020 03:10:47 +0000
Message-ID: <95829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95829
X-GitHub-Login: chekoopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Vivaldi crashes on startup. If you have some existing profile in `~/.config`, it exits without any messages.
When I move ("delete") the profile, it writes these messages:

```
/nix/store/kw1cd4hiab1dw6mxvjd11vvg8crghivj-vivaldi-3.1.1929.45-1/bin/.vivaldi-wrapped: line 67: 11931 Segmentation fault      (core dumped) mkdir -p "$USER_DATA_DIR/WidevineCdm"
/nix/store/kw1cd4hiab1dw6mxvjd11vvg8crghivj-vivaldi-3.1.1929.45-1/bin/.vivaldi-wrapped: line 64: /home/user/.config/vivaldi/WidevineCdm/latest-component-updated-widevine-cdm: No such file or directory
```

Strange enough. May be connected with #82469, as when I turn Widevine off, Vivaldi starts as usual.

### Steps to reproduce

- take nixpkgs at rev `9dac262767885b16294df9f35496b343b3ef9b9e`
- install overriden `vivaldi` with this override
```nix
vivaldi-own = unstable.vivaldi.override {
  proprietaryCodecs = true;
  enableWidevine = true;
  vivaldi-ffmpeg-codecs = unstable.vivaldi-ffmpeg-codecs;
  vivaldi-widevine = unstable.vivaldi-widevine;
};
```
- execute `vivaldi`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.42, NixOS, 20.09pre226586.571212eb839 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixpkgs-20.09pre239164.b78e08e981a, nixos-19.03.173691.34c7eb7545d"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95829
