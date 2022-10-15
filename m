From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: build doesn't include device-select and overlay layers
Date: Sat, 15 Oct 2022 04:09:22 +0000
Message-ID: <196086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196086
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Our mesa build is missing the device-select and overlay layers so that functionality doesn't work.

Add `"-D vulkan-layers=device-select,overlay"` to mesonFlags and 

```
      mv -t $drivers/lib $out/lib/libVkLayer*
      for js in $drivers/share/vulkan/implicit_layer.d/*.json; do
        substituteInPlace "$js" --replace '"libVkLayer_' '"'"$drivers/lib/libVkLayer_"
      done
```

to postInstall to get device-select working. This doesn't get the overlay working, probably needs a similar change.

Other distros eg arch do include these layers: https://github.com/archlinux/svntogit-packages/blob/a66847a882888b0c2e1f55085224ba8ac2fb3474/trunk/PKGBUILD#L56

The functionality these layers enable is described [here for device-select](https://docs.mesa3d.org/envvars.html#vulkan-mesa-device-select-layer-environment-variables).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196086
