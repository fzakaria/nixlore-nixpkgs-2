From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] plasma5: 5.21.5 -> 5.22
Date: Fri, 09 Jul 2021 10:34:39 +0000
Message-ID: <127389.c877088094@nixpkgs.nixlore.dev>
In-Reply-To: <127389@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389#issuecomment-877088094
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After 1.5 hours of compiling, I've tried this and can confirm that it seems to be working. Things I noticed:

- Konsole looks like it's using the default theme
  - This feels like it happens on every Plasma update anyway
  - Setting `QT_STYLE_OVERRIDE=Breeze` errors with:
    ```
    QApplication: invalid style override 'Breeze' passed, ignoring it.
            Available styles: Breeze, Oxygen, Windows, Fusion
    ```
    all other themes are fine.
    - Could be related to NixOS/nixpkgs#98268, although only Konsole's affected
- Notifications are still broken on Plasma Wayland
- There is a notification on launch if using runUsingSystemd that says:
  ```
  Unable to create io-slave. klauncher said: Error loading '/nix/store/9aqfx35m0x76f4qa6z6fyil7p5q1hr55-baloo-5.83.0/lib/qt-5.15.2/plugins/kf5/kio/tags.so'.
  ```
  This notifcation also appears in several other places, like the first time you open the "Places" tab in the start menu (per session), and every time you launch Dolphin (and Dolphin doesn't show any files).
  This is printed in the systemd journal:
  ```
  Jul 09 11:24:42 girafarig kded5[2858]: Could not open library '/nix/store/9aqfx35m0x76f4qa6z6fyil7p5q1hr55-baloo-5.83.0/lib/qt-5.15.2/plugins/kf5/kio/tags.so'.
  Jul 09 11:24:42 girafarig kded5[2858]: Cannot load library /nix/store/9aqfx35m0x76f4qa6z6fyil7p5q1hr55-baloo-5.83.0/lib/qt-5.15.2/plugins/kf5/kio/tags.so: (/nix/store/n20vanh45kzh3b6ygkjy4h0qa2w9capd-kio-5.83.0/lib/libKF5KIOCore.so.5: undefined symbol: _ZN4KJob14percentChangedEPS_mNS_14QPrivateSignalE)
  Jul 09 11:24:42 girafarig kded5[2726]: kf.kio.core: couldn't create slave: "klauncher said: Error loading '/nix/store/9aqfx35m0x76f4qa6z6fyil7p5q1hr55-baloo-5.83.0/lib/qt-5.15.2/plugins/kf5/kio/tags.so'."
  Jul 09 11:24:42 girafarig kded5[2726]: kf.kio.core: "Unable to create io-slave. klauncher said: Error loading '/nix/store/9aqfx35m0x76f4qa6z6fyil7p5q1hr55-baloo-5.83.0/lib/qt-5.15.2/plugins/kf5/kio/tags.so'."
  ```
- A string is printed in the middle of the background if using runUsingSystemd
  ```
  Unable to create io-slave: klauncher said: Error loading '/run/current-system/sw/lib/qt-5.15.2/plugins/kf5/kio/desktop.so'.
  ```
  Clearly related to the point above.
- Scaling the screen on Wayland causes everything, including text, to be blurry.

No obvious graphical issues introduced. OpenGL works fine.

In conclusion, most things seem to be fine, although there are issues if combined with NixOS/nixpkgs#117102.

---

Edit: upon downgrading to Plasma 5.21 sddm segfaults when launched. I ended up deleting `/var/lib/sddm` and `/tmp/sddm-*` to fix this.
