From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grass: GUI fails to launch with "ERROR: wxGUI requires wxPython. No module named wx"
Date: Wed, 22 Jul 2020 18:21:59 +0000
Message-ID: <93664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93664
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Launching GRASS fails with exit code `1` and the following output on the terminal:
```
Cleaning up temporary files...
Starting GRASS GIS...
ERROR: wxGUI requires wxPython. No module named wx
You can still use GRASS GIS modules in the command line or in Python.
ERROR: Error in GUI startup. See messages above (if any) and if necessary, please report this error to the GRASS developers.
On systems with package manager, make sure you have the right GUI package, probably named grass-gui, installed.
To run GRASS GIS in text mode use the --text flag.
Use '--help' for further options
     grass76 --help
See also: https://grass.osgeo.org/grass76/manuals/helptext.html
Exiting...
```

**To Reproduce**
Steps to reproduce the behavior:
1. Run
   ```bash
   nix run -f channel:nixos-20.03 grass -c grass76 --gui
   ```
   or
   ```bash
   nix run -f channel:nixos-unstable grass -c grass76 --gui
   ```

Note: This also happens without the `--gui` option, if you've haven't launched GRASS with `--text` before.

**Expected behavior**
The GRASS GUI appears.

**Workaround**
Force CLI mode, e.g.:
```bash
nix run -f channel:nixos-unstable grass -c grass76 --text
```

When GRASS has been launched in CLI mode before, it seems to remember that, so `--text` can be omitted on subsequent sessions:
```bash
nix run -f channel:nixos-unstable grass -c grass76
```

**Screenshots**
N/A

**Additional context**
N/A

**Notify maintainers**
@mpickering

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.51, NixOS, 20.09pre234242.c71518e75bf (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre234242.c71518e75bf, nixos-unstable-20.09pre218613.ae6bdcc5358"`
 - channels(das-g): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- grass
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93664
