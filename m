From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kitty leaks packages into system environment
Date: Sat, 07 May 2022 17:04:00 +0000
Message-ID: <171972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171972
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When installing Kitty (the terminal emulator), several paths are leaked into the system environment, as opposed to staying within the wrapped program.
In particular, the nix store path to `kitty`, `imagemagick`, `xsel`, and `ncurses.dev` are added to `PATH`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install kitty (not reproducible in `nix-shell`, I'm using `environment.systemPackages`)
2. `printenv PATH` (or `tr ':' '\n' <<< "$PATH"` since it is easier to read)
3. Observe the packages specified in kitty's `wrapProgram` ([here](https://github.com/NixOS/nixpkgs/blob/dbf2b9152fab6b6f2aa35c32d65ceec4cc61b394/pkgs/applications/terminal-emulators/kitty/default.nix#L162)) included in `PATH` as Nix store paths

### Expected behavior
The nix store paths should not be present in `PATH`, since the wrapper should use them internally.

### Screenshots
![image](https://user-images.githubusercontent.com/22727114/167264302-2a99549b-0402-4fd7-8aea-2fe8e3e421c1.png)

### Additional context
A similar problem happens with Qtile, where a number of its dependencies are leaked into `PATH` as opposed to just being wrapped, including Python, which prevents me from setting up my own Python-with-packages in my system environment because it comes before the `systemPackages` in `PATH`. However, I know that this is caused by the Qtile derivation using `python3.withPackages` as opposed to a wrapper, and will be investigating that next.

### Notify maintainers
@tex @rvolosatovs @Luflosi

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.5, NixOS, 22.05 (Quokka), 22.05.20220503.cbe587c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220428_4bb111c`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/a7vqg16mrzq49vb6j7i3ry0i49i24rvf-source`
```
Since I'm running a Flakes setup, my nixpkgs revision is `cbe587c735b734405f56803e267820ee1559e6c1`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171972
