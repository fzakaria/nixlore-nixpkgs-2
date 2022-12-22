From: =?utf-8?q?Tim_S=C3=BCberkr=C3=BCb?= <dev@timsueberkrueb.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tutanota-desktop: don't fail if tmp dir exists
Date: Thu, 22 Dec 2022 23:45:56 +0000
Message-ID: <207345.patch.61805d30920e@nixpkgs.nixlore.dev>
In-Reply-To: <207345@nixpkgs.nixlore.dev>
References: <207345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207345/commits/61805d30920efe8d56dff6f808e760f35a925dbf
X-GitHub-Login: timsueberkrueb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/tutanota-desktop/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
index 283091ccc57d..9866408c4103 100644
--- a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
+++ b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     makeWrapper ${electron}/bin/electron \
       $out/bin/tutanota-desktop \
       --add-flags $out/share/tutanota-desktop/resources/app.asar \
-      --run "mkdir /tmp/tutanota" \
+      --run "mkdir -p /tmp/tutanota" \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libsecret ]}
 
     runHook postInstall
