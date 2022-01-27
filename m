From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libreoffice: match output paths on darwin and linux
Date: Thu, 27 Jan 2022 14:19:38 +0000
Message-ID: <157010.patch.a2adccbadf19@nixpkgs.nixlore.dev>
In-Reply-To: <157010@nixpkgs.nixlore.dev>
References: <157010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157010/commits/a2adccbadf19b76f1930e499f5cd394d4d47f6be
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 542b7071a443..2cfd92fd9b6b 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -635,6 +635,11 @@ let
       ln -s $out/Applications/${appName}/Contents/MacOS/soffice $out/bin
       runHook postInstallPhase
     '';
+
+    passthru = {
+      # needed due to the wrapper.nix
+      inherit jdk;
+    };
   };
 in
 if stdenv.isDarwin
