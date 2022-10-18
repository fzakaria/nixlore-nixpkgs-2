From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam error: bwrap: Can't chdir to /home/<username>: No such file or directory
Date: Tue, 18 Oct 2022 17:25:40 +0000
Message-ID: <196506.c1282757208@nixpkgs.nixlore.dev>
In-Reply-To: <196506@nixpkgs.nixlore.dev>
References: <196506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196506#issuecomment-1282757208
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to workaround the first error by changing to root `/` before launching it from the command line.  I ran into the next error, however:
```
[douglas@beast:/]$ steam
bwrap: execvp /nix/store/8ar271sy76q77dwgjml8z297krxfy5gf-tzdata-2022d/share/zoneinfo: Permission denied
```

It seems that for every `--ro-bind` after the 20th, bwrap fails.  If I copy this script and comment out every `--ro-bind` line after the 20th (and the ro_mounts variable which contains steam-fhs), I can launch steam.  Unfortunately, steam is broken at that point.

By commenting out a subset of the `--ro-bind` lines, I'm able to get steam to launch:
```
 * /etc/zshenv
 * /etc/zshrc
 * /etc/zinputrc
 * /etc/zprofile
 * /etc/shadow
 * /etc/profiles
 * /etc/login.defs
 * /etc/sudoers
 * /etc/sudoers.d
 * /etc/localtime
 * /etc/zoneinfo
 * /etc/os-release
 * /etc/pam.d
 * /etc/fonts
 * /etc/alsa
 * /etc/asound.conf
```
