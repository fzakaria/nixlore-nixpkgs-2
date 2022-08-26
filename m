From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma: Wayland applications don't follow GTK theme
Date: Fri, 26 Aug 2022 10:34:42 +0000
Message-ID: <180720.c1228334905@nixpkgs.nixlore.dev>
In-Reply-To: <180720@nixpkgs.nixlore.dev>
References: <180720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180720#issuecomment-1228334905
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not even sure where to post this anymore, found too many separate bug reports while trying to fix this for myself, but roughly this was the chain of events:
* was only happening on Wayland for me
* `GTK_THEME=Breeze` (or `Breeze-Dark`) seems to work to fix it on every app I tried
* [a comment on a different-but-related issue](https://github.com/NixOS/nixpkgs/issues/155291#issuecomment-1014772774) made me look at `dconf-editor /org/gnome/desktop/interface`, and shockingly, *only some of the `~/gtk-{3,4}/settings.ini` entries* (that Systems Settings set) were there - notably absent: `gtk-theme`
* going into Systems Settings -> Appearance -> Application Style -> GNOME/GTK, then selecting *the same entry* from the dropdown, and clicking Apply (which I didn't expect to become available, since I didn't change entries), fixed it *instantly* (I saw a VSCode Help -> About dialog get the right title bar as I pressed the button)

My best guess so far is that something deleted some of the entries (or migrated the `.ini`s but only partially?), but I have no idea what or when. ~~I suppose I could check another machine that shares a common history with this one, and try to dig into the exact `dconf` state there, it could be years-old at this point.~~
(**EDIT**: there is no `~/.config/dconf` there, and reapplying the GTK setting in System Settings doesn't create it. I have to assume that's because that machine **does not** have `programs.dconf.enable = true;`)

Now I doubt this applies to this particular report, at least using a new user for this, but if you don't have `programs.dconf.enable = true;` in your `configuration.nix` can you try adding it, then re-setting Breeze for GTK in System Settings? If *that* works, maybe `plasma5` needs to require `dconf` by default?

**EDIT**: looks like `dconf read /org/gnome/desktop/interface/gtk-theme` is a much quicker way to confirm what's going on - for me it says `'Breeze'` after fixing it.

---

**EDIT2**: left a comment at https://bugs.kde.org/show_bug.cgi?id=447755#c6 with these suggestions:
- make sure you have `dconf`
  - for NixOS specifically: `programs.dconf.enable = true;` (maybe it should be enabled by default for plasma5, just like e.g. kde-gtk-config is?)
- run `dconf read /org/gnome/desktop/interface/gtk-theme` to confirm that it is in fact incorrect
- go in System Settings and set the Application Style GTK theme *again*
