From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak apps can't launch the default browser
Date: Tue, 06 Sep 2022 10:53:08 +0000
Message-ID: <189851.c1237989684@nixpkgs.nixlore.dev>
In-Reply-To: <189851@nixpkgs.nixlore.dev>
References: <189851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-1237989684
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading the source you provided, I see that OpenURI portal calls xdp_dbus_impl_app_chooser_call_choose_application. Where's that implemented? It seems this is the failing point.

Here's an exceprt from dbus-monitor:
```
method call time=1662371825.457775 sender=:1.4 -> destination=:1.7 serial=151 path=/org/freedesktop/portal/desktop; interface=org.freedesktop.impl.portal.AppChooser; member=ChooseApplication
   object path "/org/freedesktop/portal/desktop/request/1_31/t"
   string "org.mozilla.Thunderbird"
   string ""
   array [
   ]
   array [
      dict entry(
         string "content_type"
         variant             string "x-scheme-handler/https"
      )
      dict entry(
         string "uri"
         variant             string "https://jbdpbthere's a long URL here"
      )
   ]
method return time=1662371826.791107 sender=:1.7 -> destination=:1.4 serial=71 reply_serial=151
   uint32 1
   array [
      dict entry(
         string "choice"
         variant             string ""
      )
   ]
```

Indeed, logs show that it's the xdg-desktop-portal**-gtk** failing (looked it up by PID).
```
Sep 06 10:46:59 hostname .xdg-desktop-po[1978]: Unhandled parent window type
Sep 06 10:46:59 hostname .xdg-desktop-po[1978]: Failed to associate portal window with parent window
```

Is it being confused because I'm on Wayland?

Regardless, we've narrowed it down the likely suspect to be xdg-desktop-portal-gtk, let's see how the -kde version would fare. I uninstalled -gtk, installed -kde (though I'm still using Sway), rebooted, and now I'm getting an app picker. After choosing any browser in it, I'm getting no browsers to open. Logs show this:
```
Sep 06 13:49:55 hostname org.freedesktop.impl.portal.desktop.kde[2031]: xdp-kde-app-chooser: ChooseApplication called with parameters:
Sep 06 13:49:55 hostname org.freedesktop.impl.portal.desktop.kde[2031]: xdp-kde-app-chooser:     handle:  "/org/freedesktop/portal/desktop/request/1_25/t"
Sep 06 13:49:55 hostname org.freedesktop.impl.portal.desktop.kde[2031]: xdp-kde-app-chooser:     app_id:  "org.mozilla.Thunderbird"
Sep 06 13:49:55 hostname org.freedesktop.impl.portal.desktop.kde[2031]: xdp-kde-app-chooser:     parent_window:  ""
Sep 06 13:49:55 hostname org.freedesktop.impl.portal.desktop.kde[2031]: xdp-kde-app-chooser:     choices:  ()
Sep 06 13:49:55 hostname org.freedesktop.impl.portal.desktop.kde[2031]: xdp-kde-app-chooser:     options:  QMap(("content_type", QVariant(QString, "x-scheme-handler/https"))("uri", QVariant(QString, "https://vectorbelly.com/electrical312.html")))
Sep 06 13:49:55 hostname org.freedesktop.impl.portal.desktop.kde[2031]: kf.kirigami: Failed to find a Kirigami platform plugin
```
