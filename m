From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GTK apps in GNOME Shell under Wayland use primary keyboard layout for shortcuts instead of the active one
Date: Mon, 18 Jan 2021 21:14:39 +0000
Message-ID: <109826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109826
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

My laptop keyboard is a QWERTY keyboard which emits QWERTY keycodes. When I use it, I switch my GNOME input settings to be English (Dvorak).

My desk keyboard is a Kinesis Advantage which I type Dvorak on, and it internally translates them to QWERTY keycodes. When I use it, I switch my GNOME input settings to be English (US).

When I use the Laptop keyboard and type with my input settings set to English (Dvorak), my keystrokes are registered as Dvorak keystrokes. If I type the Dvorak letters for "Hello, v" then the terminal properly records "Hello, v". If I copy some text from another window and paste with Ctrl-Shift-v, it pastes. If I select some text in the terminal and press Ctrl-Shift-c, it copies.

When I use the Kinesis keyboard and type my input settings set to English (US), my keystrokes are registered as Dvorak keystrokes. If I type the Dvorak letters for "Hello, v" then the terminal properly records "Hello, v". **Here comes the bug:** when I press Ctrl-Shift-v, it does not paste. If I select some text in the terminal and press Ctrl-Shift-c, it does not copy. If I then use my laptop keyboard while the system is still set to English (US) and press Ctrl-Shift-v (where `v` in this case is the dvorak position of v, and is a period on the keyboard, meaning the keycode for a `.` is sent) the terminal **incorrectly according to my system's input settings** interprets it as a `v` and pastes.

GNOME Terminal appears to be reinterpreting the already-dvorak keystrokes from QWERTY to Dvorak for a second round. If I press Ctrl-Shift-period (on a QWERTY keyboard, the `.` is in the same physical location as the `v` is on Dvorak) the terminal pastes.

I am reporting this here because upstream says users shouldn't report bugs, and also that this is not a bug. I believe this is a bug because my opinion is that I should be able to use Ctrl-Shift-v and Ctrl-Shift-c to paste and copy.

Upstream (closed) ticket: https://gitlab.gnome.org/GNOME/gnome-terminal/-/issues/189

**Notify maintainers**

 @NixOS/gnome 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 20.09.2624.1eff582e7ea (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - channels(root): `"flox, nixos-20.09.2016.19db3e5ea27, nixos_stage-20.09beta913.81217f0f69a"`
 - channels(grahamc): `"flox"`
 - nixpkgs: `/etc/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109826
