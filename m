From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.44.0 -> 1.46.0
Date: Sun, 23 Jul 2023 15:44:33 +0000
Message-ID: <244763.c1646873137@nixpkgs.nixlore.dev>
In-Reply-To: <244763@nixpkgs.nixlore.dev>
References: <244763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244763#issuecomment-1646873137
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what change causes this, but on `aarch64-darwin` I get:
```
 nix log /nix/store/qg9xcbhikydy24w9wny605nwahg6cw6n-trayscale-0.9.7.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/qg9xcbhikydy24w9wny605nwahg6cw6n-trayscale-0.9.7.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/37xhcb9f44h43ijp3d877b1lhbjjn37a-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Building subPackage ./cmd/trayscale
# fyne.io/systray
systray_darwin.m:1:9: fatal error: 'Cocoa/Cocoa.h' file not found
```
