From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/26] itch: remove
Date: Fri, 18 Nov 2022 13:38:31 +0000
Message-ID: <201768.patch.b4195b142f64@nixpkgs.nixlore.dev>
In-Reply-To: <201768@nixpkgs.nixlore.dev>
References: <201768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201768/commits/b4195b142f64d35db06be1ce4f73d14b22bf00cf
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/itch/default.nix     | 99 ---------------------------------
 pkgs/top-level/aliases.nix      |  3 +-
 pkgs/top-level/all-packages.nix |  2 -
 3 files changed, 2 insertions(+), 102 deletions(-)
 delete mode 100644 pkgs/games/itch/default.nix

diff --git a/pkgs/games/itch/default.nix b/pkgs/games/itch/default.nix
deleted file mode 100644
index 7aed72dd531d..000000000000
--- a/pkgs/games/itch/default.nix
+++ /dev/null
@@ -1,99 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchpatch
-, fetchzip
-, fetchFromGitHub
-, butler
-, electron_11
-, steam-run
-, makeWrapper
-, copyDesktopItems
-, makeDesktopItem
-}:
-stdenvNoCC.mkDerivation rec {
-  pname = "itch";
-  version = "25.5.1";
-
-  src = fetchzip {
-    url = "https://broth.itch.ovh/${pname}/linux-amd64/${version}/itch.zip";
-    stripRoot = false;
-    sha256 = "sha256-ejfS+sqhacW2h8u96W4fout3V8xrBs0SrW5w/7X83m4=";
-  };
-
-  patches = [
-    # Fixes crash while browsing the store.
-    (fetchpatch {
-      name = "itch.patch";
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/itch.patch?h=itch-bin&id=0b181454567029141749f870880b10093216e133";
-      sha256 = "sha256-gmLL/BMondSflERm0z+DuGDP56JhDXiyxEwLUavTD8Q=";
-    })
-  ];
-
-  itch-setup = fetchzip {
-    url = "https://broth.itch.ovh/itch-setup/linux-amd64/1.26.0/itch-setup.zip";
-    stripRoot = false;
-    sha256 = "sha256-5MP6X33Jfu97o5R1n6Og64Bv4ZMxVM0A8lXeQug+bNA=";
-  };
-
-  icons = let sparseCheckout = "/release/images/itch-icons"; in
-    fetchFromGitHub {
-        owner = "itchio";
-        repo = pname;
-        rev = "v${version}";
-        hash = "sha256-DZBmf8fe0zw5uiQjNKXw8g/vU2hjNDa87z/7XuhyXog=";
-        inherit sparseCheckout;
-      } + sparseCheckout;
-
-  nativeBuildInputs = [ copyDesktopItems makeWrapper ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = pname;
-      exec = "itch %U";
-      tryExec = pname;
-      icon = pname;
-      desktopName = pname;
-      mimeTypes = [ "x-scheme-handler/itchio" "x-scheme-handler/itch" ];
-      comment = "Install and play itch.io games easily";
-      categories = [ "Game" ];
-    })
-  ];
-
-  # As taken from https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=itch-bin
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/share/${pname}/resources/app
-    cp -r resources/app "$out/share/${pname}/resources/"
-
-    install -Dm644 LICENSE -t "$out/share/licenses/$pkgname/"
-    install -Dm644 LICENSES.chromium.html -t "$out/share/licenses/$pkgname/"
-
-    for icon in $icons/icon*.png
-    do
-      iconsize="''${icon#$icons/icon}"
-      iconsize="''${iconsize%.png}"
-      icondir="$out/share/icons/hicolor/''${iconsize}x''${iconsize}/apps/"
-      install -Dm644 "$icon" "$icondir/itch.png"
-    done
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    makeWrapper ${steam-run}/bin/steam-run $out/bin/${pname} \
-      --add-flags ${electron_11}/bin/electron \
-      --add-flags $out/share/${pname}/resources/app \
-      --set BROTH_USE_LOCAL butler,itch-setup \
-      --prefix PATH : ${butler}/bin/:${itch-setup}
-  '';
-
-  meta = with lib; {
-    description = "The best way to play itch.io games";
-    homepage = "https://github.com/itchio/itch";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    sourceProvenance = lib.sourceTypes.binaryBytecode;
-    maintainers = with maintainers; [ pasqui23 ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d5d6b78382cb..35d26868bc74 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -658,7 +658,8 @@ mapAliases ({
   iproute = iproute2; # moved from top-level 2021-03-14
   iproute_mptcp = throw "'iproute_mptcp' has been moved to https://github.com/teto/mptcp-flake"; # Converted to throw 2022-10-04
   ipsecTools = throw "ipsecTools has benn removed, because it was no longer maintained upstream"; # Added 2021-12-15
-  itch-setup = throw "itch-setup has benn removed, use itch instead"; # Added 2022-06-02
+  itch = throw "itch has benn removed, because it depended on an insecure version of electron"; # Added 2022-11-18
+  itch-setup = throw "itch-setup has benn removed"; # Added 2022-06-02
 
   ### J ###
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 733d37c55910..65b11fd33ef2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2791,8 +2791,6 @@ with pkgs;
 
   ipgrep = callPackage ../tools/networking/ipgrep { };
 
-  itch = callPackage ../games/itch {};
-
   itd = callPackage ../applications/misc/itd { };
 
   lastpass-cli = callPackage ../tools/security/lastpass-cli { };
