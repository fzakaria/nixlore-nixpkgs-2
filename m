From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Implement two NixOS options to control the xdg-user-dirs in a better way
Date: Fri, 24 Mar 2023 15:45:45 +0000
Message-ID: <222904.c1483020453@nixpkgs.nixlore.dev>
In-Reply-To: <222904@nixpkgs.nixlore.dev>
References: <222904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222904#issuecomment-1483020453
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar 
Thank you for input! 

> It does not need to be manually invoked, it has a autostart entry so any desktop environment supporting XDG autostart will support it.

> If you do not use a pre-configured desktop environment, you are responsible for building your own.

My current configuration.nix does not add or reference "xdg-user-dirs". 
I am using preconfigured desktop:
```
services.xserver.enable=true;
services.xserver.displayManager.sddm.enable=true;
services.xserver.desktopManager.plasma5.enable=true;
```

* this configuration automatically pulls  `xdg-user-dirs` package
* default directories as per xdg-dirs spec are ignored
* it creates only "Desktop" directory: (edit:) `xdg-user-dirs-update` script is internally called only with xDESKTOP parameter
* defining manual directories [in this way](https://github.com/NixOS/nixpkgs/issues/33282#issuecomment-524555993) in configuration nix are completely ignored (#221604)
* I have to manually invoke (edit:) `xdg-user-dirs-update` script or manually place its invocation in service file or autostart for these directories to be created

Due to reasons above, I can't disable what (the way I see it) is broken. My suggestion allows precise control over xdg-user-dirs, the desktop directories can be completely ignored, built to minimum as only "Desktop", build per specification or manually customized.

> [xdg-user-dir](https://man.archlinux.org/man/xdg-user-dir.1) program reads the settings so having a service just calling does not make sense.

contents of:  /nix/store/qi2l4wmcbn9028ygg67ki25na4fnrl2l-xdg-user-dirs-0.18/bin/xdg-user-dir are as following (this is end point to where `whereis xdg-user-dir` on NixOS 22.11 points):

```
#!/nix/store/96ky1zdkpq871h2dlk198fz0zvklr1dr-bash-5.1-p16/bin/sh

test -f ${XDG_CONFIG_HOME:-~/.config}/user-dirs.dirs && . ${XDG_CONFIG_HOME:-~/.config}/user-dirs.dirs
if [ "x$1" = "xDESKTOP" ]; then
  eval echo \${XDG_${1}_DIR:-$HOME/Desktop}
else
  eval echo \${XDG_${1}_DIR:-$HOME}
fi
```
I am sure that eval statement actually writes out the directories.

> The way xdg-user-dirs works is that you need to set every directory (you can point it to $HOME if you want to disable it). And the Desktop directory is the least useful one – many modern DEs do not even have desktop.

As I see it, there is a file, which contains  default configuration "user-dirs.defaults". This file can be overriden with `environment.etc."xdg/user-dirs.defaults".text`. However, just overriding it brings no effect. Consider [this example](https://github.com/NixOS/nixpkgs/issues/221604#issuecomment-1473989401) about which files exist in the system with an override present in configuration.nix . 

Effect happens only when (edit:) `xdg-user-dirs-update` script is manually invoked. With installed Plasma desktop, it is internally  invoked only with "xDESKTOP" argument, that produces only "Desktop" directory, thus (in other words) stock or overriden configuration is ignored. 

When manually invoked, the directories are written out and the file `~/.config/user-dirs.dirs` appears for the first time.

> This is super ugly. If you want to disable it, you should just not install xdg-user-dirs. Though then you will not have XDG compliant desktop environment.

I understand, I tried my best to produce some kind of inital solution, which would fit into everyone's way of use and allow to control how "xdg-user-dirs" is handled with NixOS tools.  Using boolean value won't suffice, because there are three ways (as I see it): completely ignore xdg-user-dirs, build only Desktop folder, fully adhere to the spec (plus the method to customize these directories).
