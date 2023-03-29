From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: using a newer mesa version for drivers crashes DEs under wayland
Date: Wed, 29 Mar 2023 11:01:08 +0000
Message-ID: <223729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223729
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Changing mesa version via `hardware.opengl.mesaPackage` apparently causes modern DEs and login managers to crash:

https://github.com/NixOS/nixpkgs/issues/223458
https://github.com/NixOS/nixpkgs/issues/223331
https://github.com/NixOS/nixpkgs/issues/223535

https://github.com/NixOS/nixpkgs/pull/223530

### Expected behavior
A clear and concise description of what you expected to happen.

It should "just work".

### Additional context
Add any other context about the problem here.

Perhaps this is due to some direct dependance on mesa's libGL. If that's the case, we could make them depend on the vendor-agnostic libGL instead.

If it's due to libgbm, we might have a problem on our hands as that essentially makes `hardware.opengl.mesaPackage` useless on modern software stacks.

### Notify maintainers

@R-VdP @K900 @vcunat

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223729
