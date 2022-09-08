From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] trojita-unstable: unstable-2020-07-06 -> unstable-2022-08-22
Date: Thu, 08 Sep 2022 13:20:33 +0000
Message-ID: <190334.patch.953918a0f9d7@nixpkgs.nixlore.dev>
In-Reply-To: <190334@nixpkgs.nixlore.dev>
References: <190334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190334/commits/953918a0f9d7e24b45aefc47cdc6a607fc108767
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for compatibility with latest Akonadi version
---
 .../networking/mailreaders/trojita/default.nix     | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/trojita/default.nix b/pkgs/applications/networking/mailreaders/trojita/default.nix
index d7c7320b9e4f..cd0a61f6636d 100644
--- a/pkgs/applications/networking/mailreaders/trojita/default.nix
+++ b/pkgs/applications/networking/mailreaders/trojita/default.nix
@@ -1,6 +1,6 @@
 { akonadi-contacts
 , cmake
-, fetchgit
+, fetchFromGitLab
 , fetchsvn
 , gnupg
 , gpgme
@@ -29,12 +29,14 @@ let
   };
 in mkDerivation rec {
   pname = "trojita";
-  version = "unstable-2020-07-06";
+  version = "unstable-2022-08-22";
 
-  src = fetchgit {
-    url = "https://anongit.kde.org/trojita.git";
-    rev = "e973a5169f18ca862ceb8ad749c93cd621d86e14";
-    sha256 = "0r8nmlqwgsqkk0k8xh32fkwvv6iylj35xq2h8b7l3g03yc342kbn";
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "pim";
+    repo = "trojita";
+    rev = "91087933c5e7a03a8097c0ffe5f7289abcfc123b";
+    sha256 = "sha256-15G9YjT3qBKbeOKfb/IgXOO+DaJaTULP9NJn/MFYZS8=";
   };
 
   patches = (substituteAll {
