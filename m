From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] use libsForQt512
Date: Sat, 24 Oct 2020 12:49:35 +0000
Message-ID: <101411.c715910335@nixpkgs.nixlore.dev>
In-Reply-To: <101411@nixpkgs.nixlore.dev>
References: <101411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101411#issuecomment-715910335
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your feedback @doronbehar. I'll remove `okteta` and `k4dirstat` from this PR.

For reference I have built `dolphinEmuMaster` 3 ways on/against `20.09` to see the ui:
```
nix-build -E 'with import <nixpkgs> {}; libsForQt512.callPackage <nixpkgs/pkgs/misc/emulators/dolphin-emu/master.nix> { CoreBluetooth = null; ForceFeedback = null; IOKit = null; OpenGL = null; }'
nix-build -E 'with import <nixpkgs> {}; libsForQt514.callPackage <nixpkgs/pkgs/misc/emulators/dolphin-emu/master.nix> { CoreBluetooth = null; ForceFeedback = null; IOKit = null; OpenGL = null; }'
nix-build -E 'with import <nixpkgs> {}; libsForQt515.callPackage <nixpkgs/pkgs/misc/emulators/dolphin-emu/master.nix> { CoreBluetooth = null; ForceFeedback = null; IOKit = null; OpenGL = null; }'
```
Only building against `libsForQt512` looked correct. When I build `dolphinEmuMaster` on `unstable` the ui also looks bad.

So do you agree I should keep this PR, but only the `dolphinEmuMaster` commit (dropping the other 2) and then backport to `20.09`?
