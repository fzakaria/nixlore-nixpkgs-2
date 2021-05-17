From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: segfault on initial startup
Date: Mon, 17 May 2021 13:23:46 +0000
Message-ID: <121594.c842321241@nixpkgs.nixlore.dev>
In-Reply-To: <121594@nixpkgs.nixlore.dev>
References: <121594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121594#issuecomment-842321241
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you using the default Nextcloud directory name

I was

> tried moving the dir out of the way?

Yes, no luck:

```
$ rm -r ~/.cache/Nextcloud ~/.config/Nextcloud ~/.local/share/Nextcloud ~/Nextcloud
rm: cannot remove '/home/aengelen/.local/share/Nextcloud': No such file or directory
rm: cannot remove '/home/aengelen/Nextcloud': No such file or directory
$ nextcloud
Segmentation fault (core dumped)
```

I do notice an X11 window is briefly opened, but then immediately closes again. Interestingly a different stacktrace now:

```
#0  0x00007fffedf68210 in QScreen::geometry() const ()
   from /nix/store/vggxfml3agymsv5p32izwli8jc7hk4pf-qtbase-5.15.2/lib/libQt5Gui.so.5
#1  0x00005555556ae84e in OCC::OwncloudWizard::centerWindow() ()
#2  0x00005555556b066c in OCC::OwncloudWizard::OwncloudWizard(QWidget*) ()
#3  0x000055555564d240 in OCC::OwncloudSetupWizard::OwncloudSetupWizard(QObject*) ()
#4  0x000055555564dcf0 in OCC::OwncloudSetupWizard::runWizard(QObject*, char const*, QWidget*) ()
#5  0x000055555561d62f in OCC::Application::slotCheckConnection() ()
```

I have a dual-monitor setup, and since this pointed in that direction I disabled my second monitor. After logging in I can now use nextcloud as before again.

So I guess this issue is actually 2 issues: the original before deleting various Nextcloud files, and the issue that the Nextcloud login wizard causes a segfault on my multi-monitor setup. Let's dedicate this issue to the multi-monitor problem.

I'm using the 'Notion' window manager and the following screen layout:

```
xrandr --output eDP1 --primary --mode 3840x2160 --pos 0x804 --rotate normal --output DP1 --mode 3840x2160 --pos 3840x0 --rotate left --output DP2 --off --output DP3 --off --output VIRTUAL1 --off
```
