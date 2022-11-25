From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE, unable to read dark/light color scheme preference
Date: Fri, 25 Nov 2022 09:12:40 +0000
Message-ID: <202810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202810
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Previously, it used to be possible to query the user's dark/light color scheme preference via dbus as follows:


```sh
qdbus \
  org.freedesktop.portal.Desktop \
  /org/freedesktop/portal/desktop \
  org.freedesktop.portal.Settings.Read \
  "org.freedesktop.appearance" "color-scheme"
```

I have been using something similar to this from emacs (basically subscribing for changes to the relevant property but that difference is immatterial here) in order to have it change colour automatically.

But suddenly (I don't know when), querying dbus always returns 0 which indicates "no preference" rather than 1 or 2.

### Steps To Reproduce
Steps to reproduce the behavior:
1. set the color scheme in KDE to dark
2. run the command above and notice it returns 0
3. set the color scheme in KDE to light
4. run the command above and notice it returns 0

### Expected behavior
The returned value should indicate the dark/light preference.

### Notify maintainers
Cc: @NixOS/qt-kde

### Metadata
Latest unstable but probably stopped working within the last couple of weeks. Problem persists on the generations available locally.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202810
