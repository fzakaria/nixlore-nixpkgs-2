From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi: cleanup
Date: Sat, 06 Mar 2021 13:46:54 +0000
Message-ID: <115158.r605757985@nixpkgs.nixlore.dev>
In-Reply-To: <115158@nixpkgs.nixlore.dev>
References: <115158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115158#pullrequestreview-605757985
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Both kodi and kodi-wayland works great, tested with the sftp addon

---

Result of `nix-review pr 115158` [1](https://github.com/Mic92/nix-review)

  15 package were built:
- kodi (kodiPlugins.kodi)
  - kodi-gbm (kodiPlugins.kodi)
  - kodi-wayland (kodiPlugins.kodi)
  - kodiGBM (kodiPlugins.kodi)
  - kodiPlain (kodiPlugins.kodi)
  - kodiPlainWayland (kodiPlugins.kodi)
  - kodiPlugins.inputstream-adaptive (kodiPlugins.kodi)
  - kodiPlugins.joystick (kodiPlugins.kodi)
  - kodiPlugins.kodi-platform (kodiPlugins.kodi)
  - kodiPlugins.pvr-hdhomerun (kodiPlugins.kodi)
  - kodiPlugins.pvr-hts (kodiPlugins.kodi)
  - kodiPlugins.pvr-iptvsimple (kodiPlugins.kodi)
  - kodiPlugins.steam-controller (kodiPlugins.kodi)
  - kodiPlugins.vfs-libarchive (kodiPlugins.kodi)
  - kodiPlugins.vfs-sftp (kodiPlugins.kodi)

---

Result of `nixpkgs-hammer kodiPlain` [2](https://github.com/jtojnar/nixpkgs-hammering)

  Output:
```
When evaluating attribute ‘kodiPlain’:
warning: build-tools-in-build-inputs
unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near /home/minijackson/.cache/nix-review/pr-115158-1/nixpkgs/pkgs/applications/video/kodi/default.nix:119:5:
    |
119 |     buildInputs = [
    |     ^
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: build-tools-in-build-inputs
zip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near /home/minijackson/.cache/nix-review/pr-115158-1/nixpkgs/pkgs/applications/video/kodi/default.nix:119:5:
    |
119 |     buildInputs = [
    |     ^
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: attribute-ordering
The lists of dependencies, including the attribute “nativeBuildInputs” should preferably come before lists of dependencies’ “buildInputs” attribute in the expression.

Near /home/minijackson/.cache/nix-review/pr-115158-1/nixpkgs/pkgs/applications/video/kodi/default.nix:119:5:
    |
119 |     buildInputs = [
    |     ^
Near /home/minijackson/.cache/nix-review/pr-115158-1/nixpkgs/pkgs/applications/video/kodi/default.nix:166:5:
    |
166 |     nativeBuildInputs = [
    |     ^
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-ordering.md
warning: attribute-ordering
The attributes for overriding default phases, including the attribute “postPatch” should preferably come before attributes for overriding default phases’ “preConfigure” attribute in the expression.

Near /home/minijackson/.cache/nix-review/pr-115158-1/nixpkgs/pkgs/applications/video/kodi/default.nix:204:5:
    |
204 |     preConfigure = ''
    |     ^
Near /home/minijackson/.cache/nix-review/pr-115158-1/nixpkgs/pkgs/applications/video/kodi/default.nix:216:5:
    |
216 |     postPatch = ''
    |     ^
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-ordering.md
warning: attribute-ordering
The attributes for enabling off-by-default phases, including the attribute “doInstallCheck” should preferably come before attributes for overriding default phases’ “postInstall” attribute in the expression.

Near /home/minijackson/.cache/nix-review/pr-115158-1/nixpkgs/pkgs/applications/video/kodi/default.nix:221:5:
    |
221 |     postInstall = ''
    |     ^
Near /home/minijackson/.cache/nix-review/pr-115158-1/nixpkgs/pkgs/applications/video/kodi/default.nix:235:5:
    |
235 |     doInstallCheck = true;
    |     ^
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-ordering.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near /home/minijackson/.cache/nix-review/pr-115158-1/nixpkgs/pkgs/applications/video/kodi/default.nix:246:7:
    |
246 |       license     = licenses.gpl2;
    |       ^
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
```

Reviewed-by: minijackson <minijackson@users.noreply.github.com>
