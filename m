From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsMusl.directfb
Date: Wed, 26 Apr 2023 14:37:35 +0000
Message-ID: <218274.c1523534930@nixpkgs.nixlore.dev>
In-Reply-To: <218274@nixpkgs.nixlore.dev>
References: <218274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218274#issuecomment-1523534930
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that alpine builds with specific `--with-gfdrivers` and `--with-inputdrivers`, meaning they only build a small subset of the directfb code.

with the patches you mentioned, plus the following configureFlags, it builds:

```nix
    configureFlags = [
      "--enable-sdl"
      "--enable-zlib"
      "--with-gfxdrivers=${final.lib.concatStringsSep "," [
        "ati128"
        "ep9x"
        "gl"
        "gles2"
        #"gp2d"
        "i810"
        "i830"
        "mach64"
        #"matrox"
        "neomagic"
        "nsc"
        "nvidia"
        "omap"
        "pvr2d"
        "pxa3xx"
        #"radeon"
        #"savage"
        "sh772x"
        "sis315"
        "tdfx"
        #"unichrome"
        "vdpau"
        "vmware"
      ]}"
      "--with-inputdrivers=${final.lib.concatStringsSep "," [
        "dbox2remote"
        "dreamboxremote"
        "dynapro"
        "gunze"
        "h3600_ts"
        "input_hub"
        "joystick"
        "keyboard"
        "linuxinput"
        #"lirc"
        "mutouch"
        "penmount"
        "ps2mouse"
        "serialmouse"
        "tslib"
        "ucb1x00"
        "wm97xx"
        "zytronic"
      ]}"
      "--enable-devmem"
      "--enable-fbdev"
      "--enable-mmx"
      "--enable-sse"
      "--with-software"
      #"--with-smooth-scaling"
      "--enable-x11"
    ];
  
```
