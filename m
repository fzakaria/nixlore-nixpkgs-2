From: "Fryuni" <Fryuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add mainProgram to `xorg.xrandr`
Date: Tue, 29 Aug 2023 00:29:02 +0000
Message-ID: <252058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252058
X-GitHub-Login: Fryuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Fix warning described in https://github.com/NixOS/nixpkgs/issues/249169#issuecomment-1694749318

```
trace: warning: getExe: Package "xrandr-1.5.2" does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Otherwise, if the package does not have a main program, or if you don't control its definition, use getExe' to specify the name to the program, such as lib.getExe' foo "bar".
```

## Things done

Added `"xrandr"` as the main program name for `xorg.xrandr`.

As mentioned on https://github.com/NixOS/nixpkgs/issues/219567#issuecomment-1696595117 I think this serves as a workaround to remove the warning that is suddenly appearing for (to my understanding) any user using an xorg-based desktop environment that updated after https://github.com/NixOS/nixpkgs/pull/246386. But IMHO, the name of the executable should be included in [this](https://github.com/NixOS/nixpkgs/blob/ea5234e7073d5f44728c499192544a84244bf35a/pkgs/servers/x11/xorg/default.nix) generated file

---
GitHub: https://github.com/NixOS/nixpkgs/pull/252058
base-commit: 1734745ae78dc1a187a4ba8236a9b696b113493f
