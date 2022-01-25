From: "s-ol" <s-ol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencascade-occt without rapidjson breaks FreeCAD glTF export
Date: Tue, 25 Jan 2022 10:14:45 +0000
Message-ID: <156681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156681
X-GitHub-Login: s-ol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The FreeCAD glTF export is broken because the opencascade-occt dependency is configured without rapidjson support.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open freecad
2. Enable Logging in Output window (Right click -> Options -> Display Message Types -> Log messages)
3. Open / Select any part(s)
4. Use `File -> Export` and use the `glTF` format
5. Scroll down in the log window:
```
11:01:44  [31;1mError: glTF writer is unavailable - OCCT has been built without RapidJSON support [HAVE_RAPIDJSON undefined][0m
11:01:44  Traceback (most recent call last):
  File "<string>", line 4, in <module>
<class 'OSError'>: Cannot save to file '/home/s-ol/repos/hexpad/0xCp/0xCp.gltf'
```
### Expected behavior
The file should be exported.

### Additional context
This issue is documented in the FreeCAD forum since 2009: https://forum.freecadweb.org/viewtopic.php?f=8&t=31680&p=450917&#p450658
A note can also be found in the wiki: https://wiki.freecadweb.org/glTF

### Notify maintainers
@amiloradovsky @gebner

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.10, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(s-ol): `"nixos-unstable-22.05pre347947.689b76bcf36"`
 - channels(root): `"home-manager-21.11, nixos-21.11.334587.e6377ff3554"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
freecad was installed from `nixos-unstable`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156681
