From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: init at 0.4.1
Date: Mon, 26 Apr 2021 16:59:09 +0000
Message-ID: <95225.c826998266@nixpkgs.nixlore.dev>
In-Reply-To: <95225@nixpkgs.nixlore.dev>
References: <95225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95225#issuecomment-826998266
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested using glxgears from `mesa-demos`.

```
[nix-shell:~/.cache/nixpkgs-review/pr-95225]$ mangohud glxgears
ERROR: ld.so: object 'libMangoHud.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
MANGOHUD: Failed to open 64bit libnvidia-ml.so.1: libnvidia-ml.so.1: cannot open shared object file: No such file or directory
MANGOHUD: Failed to open 64bit libXNVCtrl.so.0: libXNVCtrl.so.0: cannot open shared object file: No such file or directory
MANGOHUD: Failed to open 64bit libX11.so.6: libX11.so.6: cannot open shared object file: No such file or directory
MANGOHUD: Failed to open 64bit libnvidia-ml.so.1: libnvidia-ml.so.1: cannot open shared object file: No such file or directory
MANGOHUD: Failed to open 64bit libXNVCtrl.so.0: libXNVCtrl.so.0: cannot open shared object file: No such file or directory
skipping config: /nix/store/5bx1vwh2v9dxbz5dss3mllrx6q5b7l0n-mesa-demos-8.4.0/bin/MangoHud.conf [ not found ]
skipping config: /home/davidak/.config/MangoHud/glxgears.conf [ not found ]
skipping config: /home/davidak/.config/MangoHud/MangoHud.conf [ not found ]
MANGOHUD: can't find file pci.ids
Version: 4.6 
Running synchronized to the vertical refresh.  The framerate should be
approximately the same as the monitor refresh rate.
329 frames in 5.0 seconds = 65.647 FPS
300 frames in 5.0 seconds = 59.890 FPS
...
```

![Screenshot from 2021-04-26 18-43-27](https://user-images.githubusercontent.com/91113/116120465-d6f0c600-a6bf-11eb-938b-06b26a4a7144.png)

Then installed it and tested in Steam by adding `mangohud %command%` to CS:GO launch options.

`[nix-shell:~/.cache/nixpkgs-review/pr-95225]$ nix-env -f nixpkgs/ -i mangohud`

That does also work.

Also tested with Half-Life 1 (32-bit).
