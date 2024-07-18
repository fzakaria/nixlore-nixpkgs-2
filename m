From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Bitfocus Companion
Date: Thu, 18 Jul 2024 16:17:20 +0000
Message-ID: <232941.c2237011055@nixpkgs.nixlore.dev>
In-Reply-To: <232941@nixpkgs.nixlore.dev>
References: <232941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232941#issuecomment-2237011055
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am also quite interested in this and would like to know the status of this.
>
> I have tried to do this with nix-shell but am running into a dependency on libX11 which I cannot seem to solve.
> [...]
> This is the error I am getting right now:
>
> ```
> └─Δ ./companion-launcher
> ./companion-launcher: error while loading shared libraries: libX11.so.6: cannot open shared object file: No such file or directory
> ```
Thanks for this idea, I went ahead and managed to resolve any further dependencies with this:
```nix
{ pkgs ? import <nixpkgs> {} }:
(pkgs.buildFHSUserEnv {
  name = "pipzone";
  targetPkgs = pkgs: (with pkgs; [
    glib
    nss
    nspr
    dbus
    atk
    cups
    libdrm
    gtk3
    pango
    cairo
    xorg.libX11
    xorg.libXcomposite
    xorg.libXdamage
    xorg.libXext
    xorg.libXfixes
    xorg.libXrandr
    xorg.libxcb
    libxkbcommon
    libudev-zero
    libusb1
    fontconfig
    alsaLib
    mesa
    expat
    corepack_18
    nodejs-18_x
]);
  runScript = "bash";
      profile = ''
       export LD_LIBRARY_PATH=${pkgs.glibc}/lib
     '';
  buildInputs = [ pkgs.corepack_18 pkgs.nodejs-18_x ];
}).env
```
to run it works either to run the `companion-launcher` or the `companion_headless.sh` scripts.
For the headless version you can use these flags:
```
--list-interfaces, 'List the available network interfaces that can be passed to --admin-interface'
--admin-port <number>, 'Set the port the admin ui should bind to, 8000
--admin-interface <string>', 'Set the interface the admin ui should bind to. The first ip on this interface will be used'
--admin-address <string>, 'Set the ip address the admin ui should bind to (default: "0.0.0.0")
--config-dir <string>', 'Use the specified directory for storing configuration. The default path varies by system, and is different to 2.2 (the old path will be used if existing config is found)'
--extra-module-path <string>, 'Search an extra directory for modules to load'
--machine-id <string>, 'Unique id for this installation'
--log-level <string>, 'Log level to output to console'
```
Things I haven't tested yet:
- if usb devices actually work (don't have one at hand atm)
- ~~write a second `nix-shell` for module development~~

Edit: added corepack and nodejs as buildinputs and with this I was able to use `yarn build` on a companion module, so I guess module development should work with this shell as well...
