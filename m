From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SwayNotificationCenter: init at 0.3
Date: Tue, 01 Feb 2022 03:24:51 +0000
Message-ID: <154259.c1026443621@nixpkgs.nixlore.dev>
In-Reply-To: <154259@nixpkgs.nixlore.dev>
References: <154259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154259#issuecomment-1026443621
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get the error COULD NOT FIND CSS FILE! REINSTALL THE PACKAGE!
``` console
$ strace -e openat,open,stat swaync |& grep swaync
<snip>
openat(AT_FDCWD, "/etc/profiles/per-user/nicolas/etc/xdg/swaync/style.css", O_RDONLY) = 9
openat(AT_FDCWD, "/etc/profiles/per-user/nicolas/etc/xdg/swaync/config.json", O_RDONLY) = 9
```
This is the log I have with the package in my `home.packages` (under Home Manager).
It does the same thing as `environment.systemPackages` in terms of linking files and folders.

I could wrap the swaync binary and append the package's `$out/etc/xdg` to `$XDG_DATA_DIRS`.
It would probably resolve your error.

> Can you add a module in nixos/modules/programs/?

I already have a working module for Home Manager (that I have not yet contributed).
I don't intend to create a module for NixOS because I personally don't manage tools like this with NixOS, so feel free to submit one.
