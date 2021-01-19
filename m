From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK apps in GNOME Shell under Wayland use primary keyboard layout for shortcuts instead of the active one
Date: Tue, 19 Jan 2021 06:59:38 +0000
Message-ID: <109826.c762643531@nixpkgs.nixlore.dev>
In-Reply-To: <109826@nixpkgs.nixlore.dev>
References: <109826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109826#issuecomment-762643531
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I then use my laptop keyboard while the system is still set to English (US) and press Ctrl-Shift-v (where `v` in this case is the dvorak position of v, and is a period on the keyboard, meaning the keycode for a `.` is sent) the terminal **incorrectly according to my system's input settings** interprets it as a `v` and pastes.

At least this definitely sounds like a bug if you are pressing a period on QWERTY keyboard with QWERTY layout and it gets recognized as a `v`.

I assume you added the layouts using Control Center (GNOME’s Settings app) and are switching them using the top panel or a keyboard shortcut. Also could you confirm whether you are running X or Wayland session (`$XDG_SESSION_TYPE` env var) and if you have IBus NixOS module enabled? And maybe double check the sent keycodes using `xev` or `sudo libinput debug-events --show-keycodes`.
