From: "altsalt" <altsalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pentablet: Unify packages?
Date: Fri, 05 Jan 2024 07:21:57 +0000
Message-ID: <213263.c1878238886@nixpkgs.nixlore.dev>
In-Reply-To: <213263@nixpkgs.nixlore.dev>
References: <213263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213263#issuecomment-1878238886
X-GitHub-Login: altsalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this under Wayland and X11 with a XP-Pen Artist 12 (2nd Gen).

The application loads on both with the same general functionality. However, on Wayland the `Work area` tab doesn't mirror what is on the screens.

That said, while the `Diagnostic tool` sees the pen, it does not seem to be picked up by the system as a mouse, table, or other input.

It isn't clear whether this relates to the underlying system or this package, and I am unsure when I'll be able to test on a different distro.

Some searching did bring up the suggestion of adding a file such as `/usr/share/libwacom/xp-pen-artist-12-2.tablet` which I've done manually, but the device still fails to be detected by `libwacom-list-local-devices`.

```bash
$ xinput list
⎡ Virtual core pointer                    	id=2	[master pointer  (3)]
⎜   ↳ Virtual core XTEST pointer              	id=4	[slave  pointer  (2)]
⎜   ↳ Elan Touchpad                           	id=10	[slave  pointer  (2)]
⎜   ↳ Elan TrackPoint                         	id=11	[slave  pointer  (2)]
⎜   ↳ HANVON UGEE Artist 12 (2nd Gen) Mouse   	id=15	[slave  pointer  (2)]
⎜   ↳ HANVON UGEE Artist 12 (2nd Gen)         	id=16	[slave  pointer  (2)]
⎣ Virtual core keyboard                   	id=3	[master keyboard (2)]
    ↳ Virtual core XTEST keyboard             	id=5	[slave  keyboard (3)]
    ↳ Power Button                            	id=6	[slave  keyboard (3)]
    ↳ Video Bus                               	id=7	[slave  keyboard (3)]
    ↳ Sleep Button                            	id=8	[slave  keyboard (3)]
    ↳ Integrated Camera: Integrated C         	id=9	[slave  keyboard (3)]
    ↳ AT Translated Set 2 keyboard            	id=12	[slave  keyboard (3)]
    ↳ ThinkPad Extra Buttons                  	id=13	[slave  keyboard (3)]
    ↳ HANVON UGEE Artist 12 (2nd Gen) Keyboard	id=14	[slave  keyboard (3)]
```
