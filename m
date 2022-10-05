From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cinnamon: locking from menu sometimes does not work
Date: Wed, 05 Oct 2022 16:32:48 +0000
Message-ID: <194612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194612
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

There is a lock button here:

| https://user-images.githubusercontent.com/20080233/194107039-7ef58ec0-e609-4784-8eff-f9700bc0e89c.png |
|:---:|

Sometimes clicking it does not work (no reaction). Looking at the journal, the issue only happens when screensaver left the bus and when clicking the button you get this from the journal:
```
JS LOG: Ignored exception from dbus method: Gio.IOErrorEnum: Cannot invoke method; proxy is for a well-known name org.cinnamon.ScreenSaver without an owner, and proxy was constructed with the G_DBUS_PROXY_FLAGS_DO_NOT_AUTO_START flag
```
The related code is at:
https://github.com/linuxmint/cinnamon/blob/5.4.0/files/usr/share/cinnamon/applets/menu%40cinnamon.org/applet.js#L2738

It looks like it tries for `/usr/bin/cinnamon-screensaver-command` and if it fails it `this._screenSaverProxy.LockRemote("");` and it looks like the path was not handled in nixpkgs. Mentioned in https://github.com/linuxmint/cinnamon-screensaver/issues/384#issuecomment-877382012 "the screensaver spawns when needed and exits once it's deactivated".

Maybe we should fix the path for cinnamon-screensaver-command in this case? (The `user@cinnamon.org` applet probably also needs a fix)

/cc @mkg20001

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194612
