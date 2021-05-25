From: "Ashe" <Ashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Runelite cannot enable GPU plugin (AMD hardware?)
Date: Tue, 25 May 2021 11:52:59 +0000
Message-ID: <123827.c847804253@nixpkgs.nixlore.dev>
In-Reply-To: <123827@nixpkgs.nixlore.dev>
References: <123827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123827#issuecomment-847804253
X-GitHub-Login: Ashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Ashe try this

I added it to my home manager file like so (I apologise if this displays my lack of experience but it seems to be built): 
```nix
  home.packages = with pkgs; [
    (callPackage ./packages/runelite/runelite.nix {})
# ...
```
After rebuilding, I get this:
```sh
~/.config/nixpkgs master* 11s
❯ home-manager switch
these derivations will be built:
  /nix/store/kwj43xrqsfb8hps6gvqyg57lafwjwqpn-runelite-2.1.5.drv
  /nix/store/rv91brdbwzwvip8c1vg53d4pqi0k7mfr-home-manager-path.drv
  /nix/store/bfhzai5zsiyink0b7wg3vbb403jfngak-activation-script.drv
  /nix/store/67bh615fsiilwj7cgd8pjbgcajzci1zq-runelite-2.1.5-fish-completions.drv
  /nix/store/b5xj9qn6iw3mrbizsnzqzgbiy7vby8pb-ashe-fish-completions.drv
  /nix/store/fkax0wi00x8yjpg9ac92cwg4id6gnm88-hm_fontconfigconf.d10hmfonts.conf.drv
  /nix/store/c2zz9kj1qj5lgvfyix3pb2i8s3rjq8wm-home-manager-files.drv
  /nix/store/4synrn0gqc3xb97h6ads8rb610q6l9sa-home-manager-generation.drv
building '/nix/store/kwj43xrqsfb8hps6gvqyg57lafwjwqpn-runelite-2.1.5.drv'...
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
Archive:  /nix/store/mxmsspzc02w70c2xqfg0cx21il9pgbdf-jogl-all-2.4.0-rc-20200429-natives-linux-amd64.jar
  inflating: /nix/store/qa9s9lv6a8pcavhhlr8dzgwa6d57cml2-runelite-2.1.5/natives/linux-amd64/libjogl_desktop.so
  inflating: /nix/store/qa9s9lv6a8pcavhhlr8dzgwa6d57cml2-runelite-2.1.5/natives/linux-amd64/libjogl_mobile.so
  inflating: /nix/store/qa9s9lv6a8pcavhhlr8dzgwa6d57cml2-runelite-2.1.5/natives/linux-amd64/libnativewindow_awt.so
  inflating: /nix/store/qa9s9lv6a8pcavhhlr8dzgwa6d57cml2-runelite-2.1.5/natives/linux-amd64/libnativewindow_drm.so
  inflating: /nix/store/qa9s9lv6a8pcavhhlr8dzgwa6d57cml2-runelite-2.1.5/natives/linux-amd64/libnativewindow_x11.so
  inflating: /nix/store/qa9s9lv6a8pcavhhlr8dzgwa6d57cml2-runelite-2.1.5/natives/linux-amd64/libnewt_drm.so
  inflating: /nix/store/qa9s9lv6a8pcavhhlr8dzgwa6d57cml2-runelite-2.1.5/natives/linux-amd64/libnewt_head.so
Archive:  /nix/store/x9xdh820lqj4bv1hblraanll1h9zp8fm-gluegen-rt-2.4.0-rc-20200429-natives-linux-amd64.jar
  inflating: /nix/store/qa9s9lv6a8pcavhhlr8dzgwa6d57cml2-runelite-2.1.5/natives/linux-amd64/libgluegen_rt.so
/nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux/setup: line 1332: --run: command not found
builder for '/nix/store/kwj43xrqsfb8hps6gvqyg57lafwjwqpn-runelite-2.1.5.drv' failed with exit code 127
cannot build derivation '/nix/store/rv91brdbwzwvip8c1vg53d4pqi0k7mfr-home-manager-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/67bh615fsiilwj7cgd8pjbgcajzci1zq-runelite-2.1.5-fish-completions.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4synrn0gqc3xb97h6ads8rb610q6l9sa-home-manager-generation.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4synrn0gqc3xb97h6ads8rb610q6l9sa-home-manager-generation.drv' failed
```
Seems like something went wrong with `stdenv-linux/setup`? Did I do something wrong?
