From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: retroarch: configuration being resetted to previous version when using "Close Content"
Date: Sun, 24 Sep 2023 17:56:05 +0000
Message-ID: <257114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257114
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Probably introduced by #244861.

Without the patch that set `handle_settings` to false, once you call "Close Content", RetroArch reloads the config from `~/.config/retroarch/retroarch.ini`, ignoring the `--appendconfig` flag. Closing RetroArch and opening again fixes the issue.

This is definitely a bug upstream, but it used to work before #244861 because we would just hack the code.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Change RetroArch in some way, for example add or remove some cores
2. Open RetroArch, load a game, press `F1` and select `Close Content`
3. Look at "Load Core" or somewhere else, you can clearly see that the newly add/removed core will be missing

### Expected behavior
`Close Content` would use the same settings as a fresh newly opened RetroArch.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Found this issue while testing #256878, but pretty sure it is reproducible in `master`.

### Notify maintainers
@bjornfor.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257114
