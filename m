From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us: no webcam video after 5.7.29123.0808
Date: Wed, 03 Nov 2021 23:26:21 +0000
Message-ID: <144562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144562
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The video feed from the webcam is black, both on a call and in settings.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Zoom
2. Settings > Video
3. Video feed is black

### Expected behavior
Zoom can display the feed from the webcam.

### Screenshots
![Screenshot from 2021-11-03 17-18-59](https://user-images.githubusercontent.com/166791/140232568-f9a2236c-6667-40a0-aa4c-ae25736c1467.png)

### Additional context
Versions later than 5.7.29123.0808 all have the problem. Running this version from a previous profile works, and so does adding an overlay to revert the version:
```nix
self: super:
{
  zoom-us = super.zoom-us.overrideAttrs (old: rec {
    version = "5.7.29123.0808";

    src = self.fetchurl {
      url = "https://zoom.us/client/${version}/zoom_x86_64.pkg.tar.xz";
      sha256 = "WAeE/2hUaQbWwDg/iqlKSZVoH3ruVHvh+9SEWdPwCIc=";
    };
  });
}
```
Running the executable from the terminal doesn't produce any messages. The only entries in the systemd journal are like this:
```
Nov 03 17:18:34 host systemd[3021]: app-gnome-Zoom-478411.scope: Succeeded.
```
Other programs (eg guvcview, MS Teams) are able to use the webcam successfully.

### Notify maintainers
@danbst @tadfisher @doronbehar
@emmanuelrosa @LutzCle

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.71, NixOS, 21.05.3990.372e59d2af7 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre-rc1`
 - channels(root): `"nixos-21.05.3990.372e59d2af7"`
 - channels($USER): `"nixpkgs-21.11pre327669.b67e752c29f"`
 - nixpkgs: `~/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144562
