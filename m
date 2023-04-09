From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gtk program about dialog close button has no function
Date: Sun, 09 Apr 2023 04:33:13 +0000
Message-ID: <115111.c1501037974@nixpkgs.nixlore.dev>
In-Reply-To: <115111@nixpkgs.nixlore.dev>
References: <115111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115111#issuecomment-1501037974
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit this issue accidentally. Probably something to be fixed on upstream? e.g. I can reproduce this with [Flathub apostrophe builds](https://flathub.org/apps/details/org.gnome.gitlab.somas.Apostrophe) and I found some discussion https://github.com/tom-james-watson/Emote/issues/21#issuecomment-736195616 ~~but I haven't tested yet~~ that line works for me.

> Maybe it is pantheon specific.

Looks like `gtk-dialogs-use-header` defaults to false on all non-GNOME desktop (click to expand)
I checked some of the defaults in [GNOME](https://github.com/GNOME/gnome-settings-daemon/blob/44.0/plugins/xsettings/gsd-xsettings-manager.c#L485), [Pantheon](https://github.com/elementary/default-settings/blob/7.0.1/overrides/default-settings.gschema.override.in#L135), [Cinnamon](https://github.com/linuxmint/cinnamon-settings-daemon/blob/5.6.2/data/org.cinnamon.settings-daemon.plugins.xsettings.gschema.xml.in.in#L48), [XFCE](https://github.com/xfce-mirror/xfce4-settings/blob/xfce4-settings-4.18.2/xfsettingsd/xsettings.xml#L46) and [MATE](https://github.com/mate-desktop/mate-desktop/blob/v1.27.1/schemas/org.mate.interface.gschema.xml#L99).

So to make this a "GNOME-like" dialog on Pantheon:
```
gsettings set org.gnome.settings-daemon.plugins.xsettings overrides "{'Gtk/DialogsUseHeader': <1>, 'Gtk/EnablePrimaryPaste': <0>, 'Gtk/ShellShowsAppMenu': <0>, 'Gtk/DecorationLayout': <'close:menu,maximize'>, 'Gtk/ShowUnicodeMenu': <0>}"
```
Then restart the opened applications to apply the changes (and to revert the changes use `gsettings reset org.gnome.settings-daemon.plugins.xsettings overrides`).

https://user-images.githubusercontent.com/20080233/230754336-fc6a8819-92c7-492a-9d25-a82d7bac8837.png
