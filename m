From: "colin-heffernan" <colin-heffernan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CAVA built without Pipewire support
Date: Fri, 18 Aug 2023 04:09:47 +0000
Message-ID: <249876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249876
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
CAVA is built without support for Pipewire, meaning that it cannot use Pipewire as an input to visualize audio.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install CAVA.
2. Set the input to Pipewire. A minimal config is as follows:
```
[input]
method = pipewire
source = alsa:pcm:1
```
3. Launch CAVA

### Expected behavior
CAVA should launch and visualize the audio using Pipewire.

### Screenshots
Not exactly a screenshot, but here's my terminal output verbatim:
```console
~ ❯ cava
shader file is empty, creating default shader file
shader file is empty, creating default shader file
shader file is empty, creating default shader file
Error loading config. cava was built without 'pipewire' input support
```

### Additional context
I tried using `overrideAttrs` to add `pipewire` to the `buildInputs`, but the build failed after failing to find `spa/param/audio/format-utils.h`.

### Notify maintainers
@offlinehacker @mirrexagon 

### Metadata
```console
~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.45, NixOS, 23.11 (Tapir), 23.11.20230816.caac0eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/hwp2x4k2p6ar2xpzbmjbl278sqxmxv0s-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249876
