From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keyboard stops working for 50 minutes
Date: Sun, 18 Apr 2021 04:10:25 +0000
Message-ID: <118954.c821928844@nixpkgs.nixlore.dev>
In-Reply-To: <118954@nixpkgs.nixlore.dev>
References: <118954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118954#issuecomment-821928844
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>to rule out the keyboard , when it happens, plug in another keyboard..and see what happens.

nothing. the additional keyboard also has power, but the computer does not receive inputs from it either

>Also what happens when you unplug your keyboard, and attached it?

nothing. still same issue

>try also to have on screen keyboard open, and see if the terminal can receive keyboard events from that...

some times the issue was solved in the second i opened the on screen keyboard (that can be activated in the pantheon settings), but now even that can't type!

>evtest

nice. that's what i was looking for

```
[nix-shell:~]$ sudo evtest
[sudo] password for davidak: 
No device specified, trying to scan all of /dev/input/event*
Available devices:
/dev/input/event0:	Sleep Button
/dev/input/event1:	Power Button
/dev/input/event2:	Power Button
/dev/input/event3:	HDA ATI HDMI HDMI/DP,pcm=3
/dev/input/event4:	HDA ATI HDMI HDMI/DP,pcm=7
/dev/input/event5:	HDA ATI HDMI HDMI/DP,pcm=8
/dev/input/event6:	HDA ATI HDMI HDMI/DP,pcm=9
/dev/input/event7:	HDA ATI HDMI HDMI/DP,pcm=10
/dev/input/event8:	HDA ATI HDMI HDMI/DP,pcm=11
/dev/input/event9:	HDA Intel PCH Front Mic
/dev/input/event10:	HDA Intel PCH Rear Mic
/dev/input/event11:	HDA Intel PCH Line
/dev/input/event12:	HDA Intel PCH Line Out
/dev/input/event13:	HDA Intel PCH Front Headphone
/dev/input/event14:	ZSA Ergodox EZ
/dev/input/event15:	ZSA Ergodox EZ System Control
/dev/input/event16:	ZSA Ergodox EZ Consumer Control
/dev/input/event17:	ZSA Ergodox EZ Keyboard
/dev/input/event18:	Logitech G403 HERO Gaming Mouse
/dev/input/event19:	Logitech G403 HERO Gaming Mouse Keyboard
/dev/input/event20:	Logitech G403 HERO Gaming Mouse Consumer Control
/dev/input/event21:	Logitech G403 HERO Gaming Mouse System Control
/dev/input/event22:	Tdlasunnic Sharkoon Gaming DAC Pro S
/dev/input/event23:	PWC snapshot button
/dev/input/event24:	WH-1000XM3 (AVRCP)
Select the device event number [0-24]: 14
Input driver version is 1.0.1
Input device ID: bus 0x3 vendor 0xfeed product 0x1307 version 0x111
Input device name: "ZSA Ergodox EZ"
Supported events:
  Event type 0 (EV_SYN)
  Event type 1 (EV_KEY)
    Event code 1 (KEY_ESC)
    Event code 2 (KEY_1)
    Event code 3 (KEY_2)
    Event code 4 (KEY_3)
...
```

when i hit enter, i see this while the keyboard works

```
Event: time 1618718328.979333, type 4 (EV_MSC), code 4 (MSC_SCAN), value 70028
Event: time 1618718328.979333, type 1 (EV_KEY), code 28 (KEY_ENTER), value 0
Event: time 1618718328.979333, -------------- SYN_REPORT ------------
```

i don't see anything when pressing the volume up, down or mute key.

that's in the other device "ZSA Ergodox EZ Consumer Control" (16)

```
Event: time 1618718468.307184, type 4 (EV_MSC), code 4 (MSC_SCAN), value c00e9
Event: time 1618718468.307184, type 1 (EV_KEY), code 115 (KEY_VOLUMEUP), value 1
Event: time 1618718468.307184, -------------- SYN_REPORT ------------
Event: time 1618718468.395137, type 4 (EV_MSC), code 4 (MSC_SCAN), value c00e9
Event: time 1618718468.395137, type 1 (EV_KEY), code 115 (KEY_VOLUMEUP), value 0
Event: time 1618718468.395137, -------------- SYN_REPORT ------------

Event: time 1618718470.931183, type 4 (EV_MSC), code 4 (MSC_SCAN), value c00ea
Event: time 1618718470.931183, type 1 (EV_KEY), code 114 (KEY_VOLUMEDOWN), value 1
Event: time 1618718470.931183, -------------- SYN_REPORT ------------
Event: time 1618718471.011131, type 4 (EV_MSC), code 4 (MSC_SCAN), value c00ea
Event: time 1618718471.011131, type 1 (EV_KEY), code 114 (KEY_VOLUMEDOWN), value 0
Event: time 1618718471.011131, -------------- SYN_REPORT ------------

Event: time 1618718472.787186, type 4 (EV_MSC), code 4 (MSC_SCAN), value c00e2
Event: time 1618718472.787186, type 1 (EV_KEY), code 113 (KEY_MUTE), value 1
Event: time 1618718472.787186, -------------- SYN_REPORT ------------
Event: time 1618718472.875135, type 4 (EV_MSC), code 4 (MSC_SCAN), value c00e2
Event: time 1618718472.875135, type 1 (EV_KEY), code 113 (KEY_MUTE), value 0
Event: time 1618718472.875135, -------------- SYN_REPORT ------------
```

let's see how it looks when the issue appears again

>So get your vala debugging skills out! :-)

they are pretty much non-existent and i don't want to go so deep into this by recompiling packages. i would have to research how to do that...
