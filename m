From: "fishy" <fishy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We should make all .desktop files executable
Date: Mon, 28 Dec 2020 20:04:57 +0000
Message-ID: <107826.c751847770@nixpkgs.nixlore.dev>
In-Reply-To: <107826@nixpkgs.nixlore.dev>
References: <107826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107826#issuecomment-751847770
X-GitHub-Login: fishy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm actually the problem seems to be more than "make them executable".

I noticed that firefox.desktop also don't use absolute path (btw I'm using `firefox-bin` and `thunderbird-bin` instead of `firefox` and `thunderbird`):
```
$ grep Exec /nix/store/mfwp4l6gdg783l65nv90yn595wixi8di-firefox-bin-84.0.1/share/applications/firefox.desktop
Exec=firefox %U
```
But I tried to patch thunderbird to be as close to that as possible and it still won't work 🤔 :
```diff
$ git diff
diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
index b1905359..3a52613e 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
@@ -147,12 +147,13 @@ stdenv.mkDerivation {
       cat > $out/share/applications/thunderbird.desktop <<EOF
       [Desktop Entry]
       Type=Application
-      Exec=$out/bin/thunderbird
+      Exec=thunderbird %U
       Icon=$out/usr/lib/thunderbird-bin-${version}/chrome/icons/default/default256.png
       Name=Thunderbird
       GenericName=Mail Reader
       Categories=Application;Network;
       EOF
+      chmod a+x $out/share/applications/thunderbird.desktop
 
       # SNAP_NAME: https://github.com/NixOS/nixpkgs/pull/61980
       # MOZ_LEGACY_PROFILES and MOZ_ALLOW_DOWNGRADE:
```
