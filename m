From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] mullvad-browser: init at 12.0.4
Date: Tue, 18 Apr 2023 13:52:54 +0000
Message-ID: <226809.c1513199929@nixpkgs.nixlore.dev>
In-Reply-To: <226809@nixpkgs.nixlore.dev>
References: <226809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226809#issuecomment-1513199929
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails with output:
```console
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/p4ij374mysxqcwl8anl2abf0366dav12-mullvad-browser-linux64-12.0.4_ALL.tar.x
source root is mullvad-browser
setting SOURCE_DATE_EPOCH to timestamp 946684800 of file mullvad-browser/start-mullvad-browser.desktop
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
/nix/store/hwfavh7gv37nmzzn25ylbk6v4fn94mr8-mullvad-browser-12.0.4/share/mullvad-browser /build/mullvad-brows
Checking mullvad-browser wrapper ...
@nix { "action": "setPhase", "phase": "installPhase" }
installing
install flags: SHELL=/nix/store/kga2r02rmyxl14sg96nxbdhifq3rb8lc-bash-5.1-p16/bin/bash install
make: *** No rule to make target 'install'.  Stop.
```

Apparently some handling of `installPhase` changed in `master`. Changing `postInstall` to `installPhase` fixes this.
