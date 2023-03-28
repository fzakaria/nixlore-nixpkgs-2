From: "Markus Kohlhase" <markus.kohlhase@slowtec.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonmail-bridge: 2.3.0 -> 3.0.21
Date: Tue, 28 Mar 2023 22:24:12 +0000
Message-ID: <223647.patch.d197edb51fd4@nixpkgs.nixlore.dev>
In-Reply-To: <223647@nixpkgs.nixlore.dev>
References: <223647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223647/commits/d197edb51fd411c966a3c4710b65ea914c405544
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/protonmail-bridge/default.nix  | 37 ++++++++-----------
 1 file changed, 15 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
index 3cac4a2dcdd6..c8a806adbcf5 100644
--- a/pkgs/applications/networking/protonmail-bridge/default.nix
+++ b/pkgs/applications/networking/protonmail-bridge/default.nix
@@ -8,45 +8,38 @@ buildGoModule rec {
     owner = "ProtonMail";
     repo = "proton-bridge";
     rev = "v${version}";
-    hash = "sha256-aRzVXmAWRifIGCAPWYciBhK9XMvsmtHc67XRoI19VYU=";
+    sha256 = "sha256-aRzVXmAWRifIGCAPWYciBhK9XMvsmtHc67XRoI19VYU=";
   };
 
-  vendorHash = "sha256-zCE4LO6m4uyOvSzhUbzH2F9EgDs0UZH4eCl6lfRjIRQ=";
+  vendorSha256 = "sha256-cTI/A/TZaBpkZk5lUh0GaW4L1w8FSTPPz7CUyotDTr4=";
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ libsecret ];
 
-  proxyVendor = true; # Bridge uses some C headers so we have to enable proxyVendor
+  buildPhase = ''
+    runHook preBuild
 
-  preBuild = ''
     patchShebangs ./utils/
-    (cd ./utils/ && ./credits.sh bridge)
+    make BUILD_TIME= -j$NIX_BUILD_CORES build-nogui
+
+    runHook postBuild
   '';
 
-  ldflags =
-    let constants = "github.com/ProtonMail/proton-bridge/v3/internal/constants"; in
-    [
-      "-X ${constants}.Version=${version}"
-      "-X ${constants}.Revision=${src.rev}"
-      "-X ${constants}.buildTime=unknown"
-      "-X ${constants}.FullAppName=ProtonMailBridge" # Should be "Proton Mail Bridge", but quoting doesn't seems to work in nix's ldflags
-    ];
-
-  subPackages = [
-    "cmd/Desktop-Bridge"
-  ];
-
-  postInstall = ''
-    mv $out/bin/Desktop-Bridge $out/bin/protonmail-bridge # The cli is named like that in other distro packages
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm555 proton-bridge $out/bin/protonmail-bridge
+
+    runHook postInstall
   '';
 
   meta = with lib; {
     homepage = "https://github.com/ProtonMail/proton-bridge";
-    changelog = "https://github.com/ProtonMail/proton-bridge/blob/${src.rev}/Changelog.md";
+    changelog = "https://github.com/ProtonMail/proton-bridge/blob/master/Changelog.md";
     downloadPage = "https://github.com/ProtonMail/proton-bridge/releases";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ mrfreezeex ];
+    maintainers = with maintainers; [ lightdiscord ];
     description = "Use your ProtonMail account with your local e-mail client";
     longDescription = ''
       An application that runs on your computer in the background and seamlessly encrypts
