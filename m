From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Delayed failure with minimal config following official docs: /boot/efi: mount(2) system call failed: No space left on device
Date: Sat, 11 Feb 2023 16:34:52 +0000
Message-ID: <214871.c1426817243@nixpkgs.nixlore.dev>
In-Reply-To: <214871@nixpkgs.nixlore.dev>
References: <214871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214871#issuecomment-1426817243
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am now suspecting that the problematic part of your configuration is this one:

```
boot.loader.grub.extraPrepareConfig = ''
  mkdir -p /boot/efis
  for i in  /boot/efis/*; do mount -a $i ; done

  mkdir -p /boot/efi
  mount /boot/efi
'';
```

As you can see, this is calling `mount` a few times, perhaps every time `nixos-rebuild switch` is called?

The `-a` switch in `mount` might be what is causing the same mountpoint to be mounted several times, over and over again, although I'm not entirely sure about this.

Either way, as I mentioned in my last comment, it would be great if you could confirm that the output of `cat /proc/self/mountinfo` will be larger than expected (after you've been using your system for a few days, including using `nixos-rebuild switch` a few times).

But I suspect your issues will disappear if you get rid of these extra `extraPrepareConfig` `mount` commands and use something similar to my configuration instead.
