From: "ebdavison" <ebdavison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Bitfocus Companion
Date: Mon, 10 Jun 2024 15:20:22 +0000
Message-ID: <232941.c2158644590@nixpkgs.nixlore.dev>
In-Reply-To: <232941@nixpkgs.nixlore.dev>
References: <232941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232941#issuecomment-2158644590
X-GitHub-Login: ebdavison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also quite interested in this and would like to know the status of this.

I have tried to do this with nix-shell but am running into a dependency on libX11 which I cannot seem to solve.
```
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
    #xorg
    #libX11
]);
  runScript = "bash";
      profile = ''
       export LD_LIBRARY_PATH=${pkgs.glibc}/lib
     '';
}).env
```
This is the error I am getting right now:
```
└─Δ ./companion-launcher
./companion-launcher: error while loading shared libraries: libX11.so.6: cannot open shared object file: No such file or directory

```
