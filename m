From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mailspring 1.10.3 fails to launch with ozone-platform=Wayland
Date: Sat, 28 May 2022 04:23:49 +0000
Message-ID: <175069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175069
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Mailspring 1.10.3, which was merged in 32bcc243c45e3536714231a176d2d91583c3756c, updated to Electron 17.4, yet it cannot be started with the Wayland backend!

### Steps To Reproduce
Steps to reproduce the behavior:

1. Run a Wayland session

2. `nix-shell -I "nixpkgs=https://github.com/nixos/nixpkgs/archive/32bcc243c45e3536714231a176d2d91583c3756c.tar.gz" -p "mailspring.overrideAttrs(drv: { buildInputs = drv.buildInputs or [ ] ++ [ libglvnd ]; })"`

3. `strace -f mailspring --ozone-platform=wayland`

    A window appears after a few hundred milliseconds.

    ```
    Running database migrations
    App load time: 594ms
    ```
4. `mailspring --ozone-platform=wayland`

    No window appears and the following log is produced

    ```
    [147490:0528/000909.742204:ERROR:egl_util.cc(74)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
    [147490:0528/000909.743600:ERROR:viz_main_impl.cc(188)] Exiting GPU process due to errors during initialization
    Running database migrations
    App load time: 293ms
    </snip>
    ```
### Expected behavior

I'm not sure why mailspring only finds libGLESv2 when ran through strace (probably touches dll loading or uses ld-preload?).

Mailspring should start correctly.

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers
@primeos for all the Wayland knowledge you have :)
@doronbehar

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.5-zen1, NixOS, 22.05 (Quokka), 22.05.20220514.38f7769`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175069
