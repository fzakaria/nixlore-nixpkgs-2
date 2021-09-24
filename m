From: "dbusan" <dbusan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnuradio 3.8 installation not detecting other installed gr-packages
Date: Fri, 24 Sep 2021 16:01:56 +0000
Message-ID: <139334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139334
X-GitHub-Login: dbusan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am having trouble running gnuradio3_8 with support for available extra packages. Not sure if I am doing something wrong. I tried on Ubuntu 20.04 under WSL2. I also tried on a fresh Ubuntu 20.04 VM running inside Vmware player with the same results.
```nix-env -iA nixpkgs.gnuradio3_8 nixpkgs.gnuradio3_8.pkgs.limesdr``` installs successfully and I can successfully run gnuradio, however I cannot see the limesdr sink/source blocks. It seems that the GRC_BLOCKS_PATH is missing the other store paths where the plugins are installed because it only looks for blocks in one location:
```gnuradio-companion
<<< Welcome to GNU Radio Companion 3.8.3.1 >>>
Block paths:
/nix/store/r5imq1hzdcvw19i31234xv01ncsa94nf-gnuradio-3.8.3.1/share/gnuradio/grc/blocks
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. install gnuradio3.8 and limesdr with ```nix-env -iA nixpkgs.gnuradio3_8 nixpkgs.gnuradio3_8.pkgs.limesdr```
2. run gnuradio-companion
3. limesdr sink/sources are missing

### Expected behavior
Expected to see additional installed packages.

### Additional context
I also tried installing all packages with ```nix-env -iA nixpkgs.gnuradio3_8.pkgs``` but that doesn't run at all. Attempting to run gnuradio-companion fails with the error message ```Cannot import gnuradio```.

### Notify maintainers
@doronbehar @bjornfor @fpletz

### Metadata
#### Ubuntu 20.04 WSL2 metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 5.10.16.3-microsoft-standard-WSL2, Ubuntu, 20.04.3 LTS (Focal Fossa)`
- multi-user?: `no`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3.15`
- channels(user): `"nixpkgs-21.11pre317666.1a56d76d718"`
- nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`  
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: gnuradio3_8
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139334
