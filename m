From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.video.hidpi.enable fails to set the console font early with systemd stage 1
Date: Sat, 04 Jun 2022 19:11:43 +0000
Message-ID: <172403.c1146670999@nixpkgs.nixlore.dev>
In-Reply-To: <172403@nixpkgs.nixlore.dev>
References: <172403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172403#issuecomment-1146670999
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it can’t, because `/etc/vconsole.conf` points to a font file that’s not present in the initrd.

```console
$ systemctl status systemd-vconsole-setup
○ systemd-vconsole-setup.service - Setup Virtual Console
     Loaded: loaded (/etc/systemd/system/systemd-vconsole-setup.service; linked; vendor preset: enabled)
     Active: inactive (dead) since Sat 2022-06-04 09:37:52 PDT; 1min 38s ago
       Docs: man:systemd-vconsole-setup.service(8)
             man:vconsole.conf(5)
   Main PID: 151 (code=exited, status=0/SUCCESS)

Jun 04 09:37:45 localhost systemd-vconsole-setup[153]: setfont: ERROR setfont.c:421 kfont_load_font: Unable to find file: /nix/store/wdrs5dxk88jg8jd6maxqsgsrcr3mvjrj-terminus-font-4.49.1/share/consolefonts/ter-v32n.psf.gz
```
