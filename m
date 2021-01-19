From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK apps in GNOME Shell under Wayland use primary keyboard layout for shortcuts instead of the active one
Date: Tue, 19 Jan 2021 14:44:18 +0000
Message-ID: <109826.c762886019@nixpkgs.nixlore.dev>
In-Reply-To: <109826@nixpkgs.nixlore.dev>
References: <109826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109826#issuecomment-762886019
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume you added the layouts using Control Center (GNOME’s Settings app) and are switching them using the top panel or a keyboard shortcut.

Yep!

> Also could you confirm whether you are running X or Wayland session (`$XDG_SESSION_TYPE` env var)

```
$ echo $XDG_SESSION_TYPE
wayland
```

> and if you have IBus NixOS module enabled?

I don't have anything manually enabled, and:

```
$ nixos-option i18n.inputMethod.ibus.engines
Value:
[ ]

Default:
[ ]
```

> And maybe double check the sent keycodes using `xev` or `sudo libinput debug-events --show-keycodes`.

My machine has is in QWERTY mode -- English (US).

On the laptop keyboard, pressing Ctrl, Shift, `I` (the symbol on the key says `I`, which is the Dvorak location for `C`) individually:

```
 event0   KEYBOARD_KEY     +0.353s	KEY_LEFTCTRL (29) pressed
 event0   KEYBOARD_KEY     +0.580s	KEY_LEFTCTRL (29) released
 event0   KEYBOARD_KEY     +0.953s	KEY_I (23) pressed
 event0   KEYBOARD_KEY     +1.243s	KEY_I (23) released
 event0   KEYBOARD_KEY     +2.329s	KEY_LEFTCTRL (29) pressed
 event0   KEYBOARD_KEY     +2.453s	KEY_LEFTCTRL (29) released
```

On the kinesis, pressing Control, Shift, `C` (which is in the physical location of the `I` key, but my Kineslis keyboard is configured to internally convert that to Dvorak):

```
 event256  KEYBOARD_KEY     +0.000s	KEY_LEFTCTRL (29) pressed
 event256  KEYBOARD_KEY     +0.148s	KEY_LEFTCTRL (29) released
 event256  KEYBOARD_KEY     +0.385s	KEY_LEFTSHIFT (42) pressed
 event256  KEYBOARD_KEY     +0.559s	KEY_LEFTSHIFT (42) released
 event256  KEYBOARD_KEY     +0.831s	KEY_C (46) pressed
 event256  KEYBOARD_KEY     +0.944s	KEY_C (46) released
```



On the laptop keyboard, pressing Ctrl, Shift, `I` (the symbol on the key says `I`, which is the Dvorak location for `C`) together. Note: This **copied** the text I had selected despite my input settings being QWERTY:

```
 event0   KEYBOARD_KEY     +2.945s	KEY_LEFTCTRL (29) pressed
 event0   KEYBOARD_KEY     +2.984s	KEY_LEFTSHIFT (42) pressed
 event0   KEYBOARD_KEY     +3.454s	KEY_I (23) pressed
 event0   KEYBOARD_KEY     +3.571s	KEY_I (23) released
 event0   KEYBOARD_KEY     +3.799s	KEY_LEFTSHIFT (42) released
 event0   KEYBOARD_KEY     +3.807s	KEY_LEFTCTRL (29) released
```

On the kinesis, pressing Control, Shift, `C` (which is in the physical location of the `I` key, but my Kineslis keyboard is configured to internally convert that to Dvorak) together. Note: this **does not** actually copy:

```
 event256  KEYBOARD_KEY     +2.936s	KEY_LEFTCTRL (29) pressed
 event256  KEYBOARD_KEY     +2.948s	KEY_LEFTSHIFT (42) pressed
 event256  KEYBOARD_KEY     +3.204s	KEY_C (46) pressed
 event256  KEYBOARD_KEY     +3.336s	KEY_C (46) released
 event256  KEYBOARD_KEY     +3.536s	KEY_LEFTCTRL (29) released
 event256  KEYBOARD_KEY     +3.540s	KEY_LEFTSHIFT (42) released
```

Some weirdness:

On the kinesis, if I instead press Control, Shift, `.` (which is in the physical location of the `E` key, but my Kineslis keyboard is configured to internally convert that to Dvorak) together, it **does** manage to paste:

```
 event256  KEYBOARD_KEY     +2.218s	KEY_LEFTCTRL (29) pressed
 event256  KEYBOARD_KEY     +2.230s	KEY_LEFTSHIFT (42) pressed
 event256  KEYBOARD_KEY     +3.064s	KEY_DOT (52) pressed
 event256  KEYBOARD_KEY     +3.182s	KEY_DOT (52) released
 event256  KEYBOARD_KEY     +3.220s	KEY_LEFTSHIFT (42) released
 event256  KEYBOARD_KEY     +3.232s	KEY_LEFTCTRL (29) released
```

Some weirdness which points to this having to do specifically with Shift being involved...:

On the kinesis, if I instead press Control, `c` (which is in the physical location of the `I` key, but my Kineslis keyboard is configured to internally convert that to Dvorak) together, it correctly terminates processes:

```
 event256  KEYBOARD_KEY     +2.890s	KEY_LEFTCTRL (29) pressed
 event256  KEYBOARD_KEY     +3.084s	KEY_C (46) pressed
 event256  KEYBOARD_KEY     +3.182s	KEY_C (46) released
 event256  KEYBOARD_KEY     +3.194s	KEY_LEFTCTRL (29) released
```

On the laptop keyboard, pressing Ctrl, `I` (the symbol on the key says `I`, which is the Dvorak location for `C`) together, it does not terminate process:

```
-event0   KEYBOARD_KEY     +11.546s	KEY_LEFTCTRL (29) pressed
 event0   KEYBOARD_KEY     +11.797s	KEY_I (23) pressed
 event0   KEYBOARD_KEY     +11.909s	KEY_I (23) released
 event0   KEYBOARD_KEY     +11.998s	KEY_LEFTCTRL (29) released
```
