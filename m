From: "51k34" <51k34@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_how_to_install_Maplesoft_Maple_2019.0_on_Linux_by_any_way?= =?utf-8?q?=EF=BC=9F?=
Date: Thu, 20 Mar 2025 11:28:26 +0000
Message-ID: <97498.c2740069687@nixpkgs.nixlore.dev>
In-Reply-To: <97498@nixpkgs.nixlore.dev>
References: <97498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97498#issuecomment-2740069687
X-GitHub-Login: 51k34
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way is to use nix-ld, it has worked for me after installing the most common lsb binaries and some additional ones. Here is my config:
```
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [

#Maple
    xorg.libXi
    dejavu_fonts
    corefonts
    javaPackages.openjfx21
    gtk3
    glib

 #X11 dependencies (for GUI apps)
    xorg.libX11
    xorg.libXext
    xorg.libXrender
    xorg.libXtst

 #fonts
    fontconfig
    freetype

    ];
```

How I found out what to install was to launch maple through the terminal(/home/$user/maple2024/bin/xmaple) and when it threw the error `/home/siken/maple2024/jre.X86_64_LINUX/lib/libfontmanager.so: libfreetype.so.6: cannot open shared object file: No such file or directory` I installed (in this example libfreetype) the library it was missing.
Just in case your installation needs additional dependencies

it has to be said that the TestMaple binary throws the error
```
# Test l00: for distributed versions of MAPLE
bytes used=4689720, alloc=8781824, time=0.04
No differences encountered
rm: cannot remove 'tmp': No such file or directory
rm: cannot remove 'ZMpLtmp': No such file or directory
rm: cannot remove 'ZMpLtmp.m': No such file or directory
```

but other then that it works
