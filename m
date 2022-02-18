From: "barinov274" <barinov274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs / steam / steam-run can't run 32-bit game
Date: Fri, 18 Feb 2022 12:42:10 +0000
Message-ID: <160619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160619
X-GitHub-Login: barinov274
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run 
`NIXPKGS_ALLOW_UNFREE=1 nix-shell -p steam-run --impure `
and then run
`steam-run ./hl2.sh`
It wrote 
```SDL video target is 'x11'
SDL video target is 'x11'
Failed to create GL context: Could not create GL context
```
What do I need to do to solve this problem?

When I run another 32-bit game `steam-run ./lc.sh' it wrote

```
libGL error: MESA-LOADER: failed to open radeonsi: /home/max/max_arch/Prospekt/steam-runtime/i386/lib/i386-linux-gnu/libgcc_s.so.1: version `GCC_7.0.0' not found (required by /run/opengl-driver-32/lib/dri/radeonsi_dri.so) (search paths /run/opengl-driver-32/lib/dri, suffix _dri)
libGL error: failed to load driver: radeonsi
libGL error: MESA-LOADER: failed to open swrast: /home/max/max_arch/Prospekt/steam-runtime/i386/lib/i386-linux-gnu/libgcc_s.so.1: version `GCC_7.0.0' not found (required by /run/opengl-driver-32/lib/dri/swrast_dri.so) (search paths /run/opengl-driver-32/lib/dri, suffix _dri)
libGL error: failed to load driver: swrast
X Error of failed request:  BadValue (integer parameter out of range for operation)
  Major opcode of failed request:  149 (GLX)
  Minor opcode of failed request:  3 (X_GLXCreateContext)
  Value in failed request:  0x0
  Serial number of failed request:  100
  Current serial number in output stream:  101
/home/max/max_arch/Prospekt/lc.sh: строка 50: 25826 Segmentation fault      (стек памяти сброшен на диск) ${GAME_DEBUGGER} "${GAMEROOT}"/${GAMEEXE} "$@"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160619
