From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox 98 uses incorrect wmclass
Date: Mon, 21 Mar 2022 13:14:14 +0000
Message-ID: <165107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165107
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Firefox 98 sets `firefox-default` as wmclass for its windows. This does not match the implicit wmclass of the desktop file (`firefox`), making GNOME dissociate them from the launcher icons.

### Steps To Reproduce

1. Rebuild GNOME session with Firefox 98 (have Firefox pinned in the panel)
2. Start Firefox
3. Notice there are two Firefox icons in the panel.

### Expected behavior
Firefox windows should re-use the launcher icons.

### Additional context
Looks like `RemotingName=firefox-default` in `${firefox.unwrapped}/lib/firefox/application.ini` might something to do with it (it was `RemotingName=firefox` previously). Likely originating from this bug https://bugzilla.mozilla.org/show_bug.cgi?id=1530052.

### Notify maintainers
cc @buckley310 @K900 who talked about this on Matrix
cc @mweinelt who updated it in https://github.com/NixOS/nixpkgs/pull/163197

### Metadata

NixOS unstable 9bc841fec1c0e8b9772afa29f934d2c7ce57da8e

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165107
