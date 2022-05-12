From: "IllustratedMan-code" <IllustratedMan-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xorg.libXi pkg-config does not include xorg.libXfixes cflags
Date: Thu, 12 May 2022 20:02:20 +0000
Message-ID: <172748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172748
X-GitHub-Login: IllustratedMan-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have been trying to build the godot game engine using a flake. I was able to get a successful build working, but I had fork the project and add a `env.ParseConfig("pkg-config xfixes --cflags")` to their detect.py script (using the scons build system). This is strange, because there is already a pkg-config line for xi in their script `env.ParseConfig("pkg-config xi --cflags --libs")`. xi should also include the flags for xfixes.

More information can be found in this issue on the godot repository: https://github.com/godotengine/godot/issues/59913

### Steps To Reproduce
Steps to reproduce the behavior:
1. clone my flake repository from here: https://github.com/IllustratedMan-code/Godot-Flake
2. make sure flakes are enabled
3. run `nix build`

### Expected behavior
I expected the `pkg-config xi` line to function normally by also including the flags for xfixes.

### Notify maintainers
@TredwellGit
@vcunat
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
his path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/qypk3gzaf4p5bhzmyzjmlycs8v2sdw2h-nix-info
copying path '/nix/store/qypk3gzaf4p5bhzmyzjmlycs8v2sdw2h-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.32, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220505_f4102de`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172748
