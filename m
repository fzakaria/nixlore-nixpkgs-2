From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: init at 2.11.0
Date: Wed, 28 Dec 2022 18:01:55 +0000
Message-ID: <207534.r1231577239@nixpkgs.nixlore.dev>
In-Reply-To: <207534@nixpkgs.nixlore.dev>
References: <207534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207534#pullrequestreview-1231577239
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The order of commits should be fixed: First `eglexternalplatform`, then `mir`.

Starting to run out of suggestions for things that could be improved, I promise! :smile:

Some notes on all the Mir stuff, after toying around with it abit more:

---

The `miral-app` script wants `inotify-tools` so it can nicely wait for things to appear in the background. I don't know if this script matters to how Lomiri will be launched, might make sense to patch it in:
```
↪ /nix/store/wa9fkqzb10zfxlymg11z115mfb058fyk-mir-2.10.0/bin/miral-app -kiosk -terminal kitty
/nix/store/wa9fkqzb10zfxlymg11z115mfb058fyk-mir-2.10.0/bin/miral-app: line 87: inotifywait: command not found
/nix/store/wa9fkqzb10zfxlymg11z115mfb058fyk-mir-2.10.0/bin/miral-app: line 87: inotifywait: command not found
/nix/store/wa9fkqzb10zfxlymg11z115mfb058fyk-mir-2.10.0/bin/miral-app: line 87: inotifywait: command not found
/nix/store/wa9fkqzb10zfxlymg11z115mfb058fyk-mir-2.10.0/bin/miral-app: line 87: inotifywait: command not found
/nix/store/wa9fkqzb10zfxlymg11z115mfb058fyk-mir-2.10.0/bin/miral-app: line 87: inotifywait: command not found
/nix/store/wa9fkqzb10zfxlymg11z115mfb058fyk-mir-2.10.0/bin/miral-app: line 87: inotifywait: command not found
/nix/store/wa9fkqzb10zfxlymg11z115mfb058fyk-mir-2.10.0/bin/miral-app: line 87: inotifywait: command not found
/nix/store/wa9fkqzb10zfxlymg11z115mfb058fyk-mir-2.10.0/bin/miral-app: line 87: inotifywait: command not found
/nix/store/wa9fkqzb10zfxlymg11z115mfb058fyk-mir-2.10.0/bin/miral-app: line 87: inotifywait: command not found
/nix/store/wa9fkqzb10zfxlymg11z115mfb058fyk-mir-2.10.0/bin/miral-app: line 87: inotifywait: command not found
/nix/store/wa9fkqzb10zfxlymg11z115mfb058fyk-mir-2.10.0/bin/miral-app: line 87: inotifywait: command not found
[2022-12-28 15:44:24.815614] <information> mirserver: Starting
```
---

The `miral-terminal` script is supposed to check for a range of different terminal emulators and launch one as the terminal inside Mir, on my system it can find none.

> `for terminal in gnome-terminal.real gnome-terminal weston-terminal qterminal lxterminal x-terminal-emulator xdg-terminal`

I use none of the named terminals there. `x-terminal-emulator` is Debianism for their alternatives system where you would register your preferred terminal emulator. `xdg-terminal`… I don't know what that is.
`xterm` doesn't launch reliably. In kiosk mode it can't find a `DISPLAY`, likely because it doesn't use Xwayland there. Not sure how this should be handled. For now, `miral-app -terminal <terminal>` lets you override `miral-terminal` with whatever you wish to use instead.

---

(Mir? `miral-shell`?) seems to need a full path to `Xwayland`, else it won't launch. Looks like the default for this is set [here](https://github.com/MirServer/mir/blob/7096f877888496f2eb6144743a511c866b38e460/src/miral/x11_support.cpp#L61-L63). Don't know if we should ultimately just hardcode an `Xwayland` into there or work around this via some more configurable way (if there is one):
```
Mir fatal error: Cannot execute Xwayland: --xwayland-path /usr/bin/Xwayland
Aborted (core dumped)
```
---

It also expects Ubuntu's cursor themes to be present:
```
[2022-12-28 16:49:41.945210] < -warning- > miral: Failed to load cursor theme: default
[2022-12-28 16:49:41.945302] < -warning- > miral: Failed to load cursor theme: DMZ-White
ERROR: /build/source/src/miral/cursor_theme.cpp(74): Throw in function miral::CursorTheme::operator()(mir::Server&) const::<lambda()>
Dynamic exception type: boost::wrapexcept<std::runtime_error>
std::exception::what: Failed to load cursor theme: default:DMZ-White
```
AFAICT we actually have them packaged under `vanilla-dmz`? Or at least we're using the correct source there, but instead of installing them as `DMZ-White` and `DMZ-Black` they're called `Vanilla-DMZ` and `Vanilla-DMZ-AA` respectively… Not sure if there's a reason for that.

As a test I've tried to symlink them to the names they should have, adding them to `XCURSOR_PATH` in a `nix-shell` and using `--xwayland-path`. This seems to make Mir much happier and `miral-shell` usable (via `miral-app` wrapper due to the `miral-terminal` stuff):

https://user-images.githubusercontent.com/23431373/209839480-5064d753-e43b-4dab-880a-ed33752d0ae4.mp4

On a tty as well:

![image](https://user-images.githubusercontent.com/23431373/209848669-a753b2d0-7dd2-45fb-ac1f-371afbb1fcdd.png)

And on aarch64-linux hardware:

![image](https://user-images.githubusercontent.com/23431373/209861649-4a780fe3-c522-415c-8393-7b62d3847af0.png)
