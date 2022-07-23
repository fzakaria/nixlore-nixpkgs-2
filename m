From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pulseaudioFull: fix wrapGApp wrapping, fix vm tests
Date: Sat, 23 Jul 2022 13:50:18 +0000
Message-ID: <180976.c1193128936@nixpkgs.nixlore.dev>
In-Reply-To: <180976@nixpkgs.nixlore.dev>
References: <180976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180976#issuecomment-1193128936
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it, forgot to check the hidden files:

```console
$ ls -lshA /nix/store/080v37wdjqrcscljklimk7p6zhpqzwsj-pulseaudio-15.0/bin
total 508K
 16K -r-xr-xr-x 1 root root  16K Jan  1  1970 pacat
 64K -r-xr-xr-x 1 root root  61K Jan  1  1970 .pacat-wrapped
 16K -r-xr-xr-x 1 root root  16K Jan  1  1970 pacmd
 24K -r-xr-xr-x 1 root root  21K Jan  1  1970 .pacmd-wrapped
 16K -r-xr-xr-x 1 root root  16K Jan  1  1970 pactl
 92K -r-xr-xr-x 1 root root  90K Jan  1  1970 .pactl-wrapped
 16K -r-xr-xr-x 1 root root  16K Jan  1  1970 padsp
4,0K -r-xr-xr-x 1 root root 2,4K Jan  1  1970 .padsp-wrapped
 16K -r-xr-xr-x 1 root root  16K Jan  1  1970 pa-info
4,0K -r-xr-xr-x 1 root root 2,1K Jan  1  1970 .pa-info-wrapped
4,0K lrwxrwxrwx 1 root root    5 Jan  1  1970 pamon -> pacat
4,0K lrwxrwxrwx 1 root root    5 Jan  1  1970 paplay -> pacat
4,0K lrwxrwxrwx 1 root root    5 Jan  1  1970 parec -> pacat
4,0K lrwxrwxrwx 1 root root    5 Jan  1  1970 parecord -> pacat
 16K -r-xr-xr-x 1 root root  16K Jan  1  1970 pasuspender
 24K -r-xr-xr-x 1 root root  23K Jan  1  1970 .pasuspender-wrapped
 16K -r-xr-xr-x 1 root root  16K Jan  1  1970 pax11publish
 20K -r-xr-xr-x 1 root root  17K Jan  1  1970 .pax11publish-wrapped
 16K -r-xr-xr-x 1 root root  16K Jan  1  1970 pulseaudio
112K -r-xr-xr-x 1 root root 112K Jan  1  1970 .pulseaudio-wrapped
 16K -r-xr-xr-x 1 root root  16K Jan  1  1970 start-pulseaudio-x11
4,0K -r-xr-xr-x 1 root root 2,6K Jan  1  1970 .start-pulseaudio-x11-wrapped
```

But apparently we now have the same binaries in the package twice, `diff /nix/store/4f9zi1250bcm869kk6c3zgqpci9ysgmj-pulseaudio-15.0/{.bin-unwrapped/pulseaudio,bin/.pulseaudio-wrapped}` does not return any differences.

Can we somehow remove one of the binaries or does the whole perceived path and executable logic not add up anymore?
