From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installation instructions assume no issues
Date: Mon, 09 May 2022 06:34:33 +0000
Message-ID: <172135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172135
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my 5-6 month old PC, I booted from the minimal ISO for the latest official version of NixOS, particularly 21.11.  Per the NixOS manual, I ran `sudo systemctl start wpa_supplicant` followed by `wpa_cli`.  The latter gave the error "Could not connect to wpa_supplicant".  I then tried the gnome ISO, and ran `nmtui`.  It was unclear how to use it, as the manual didn't specify.  I went to "Edit Connection", and the list was empty.  I ran `ip link show` and found that the only network device was loopback.  I guessed that this meant that this version of NixOS didn't support my new hardware, particularly my WiFi hardware.

Asking around, I discovered the existence of http://releases.nixos.org/?prefix=nixos/unstable/.  I downloaded the latest gnome ISO from there.  After booting from this, I found that `ip link show` actually listed my network devices.  I found, however, that after disabling Network Manager, and starting wpa_supplicant, I got the same error from wpa_cli.  I switched back to Network Manager, and the Edit Connection list still didn't show my wifi device, but the Activate Connection screen showed available networks.  I picked one and was able to connect and then proceed with installation.

I understand that there is going to be some delay for supporting newer hardware, but it seems this should be explicitly acknowledged by the site and the manual.  Particularly, unstable nixpkgs is _not_ just an optional source of cutting edge versions; rather, it is mandatory if you're attempting to install on relatively new hardware.  Thus, I suggest that the [downloads page](https://nixos.org/download.html) should mention the availability of unstable versions of the ISOs for those with newer hardware.

Also, the NixOS manual should not just quietly assume the network connection critical to installation will just work.  It should have the user first test for the availability of their network devices, such as with `ip link show`, and if absent, recommend trying the latest unstable ISO instead.  If wpa_supplicant/wpa_cli can work with the user's hardware, but require some kind of additional configuration or parameters, these should be mentioned in the manual.  If these tools simply won't work with their hardware, and Network Manager is required, then it seems like that should be included in the "minimal ISO", and the manual should suggest NM as a fallback for when the wpa tools fail.  Basically, the manual should offer some troubleshooting help with what I would think are pretty common scenarios.

Also, it should provide some instructions on what to actually _do_ in `nmtui` rather than just assuming familiarity.  It isn't entirely obvious whether one is supposed to edit or activate a connection.  And it's exacerbated when things aren't working, because it's unclear what it _should_ look like.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172135
