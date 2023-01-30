From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/61] wav2letter_0_2: FIXME flashlight must be build in distributed mode
Date: Mon, 30 Jan 2023 10:02:15 +0000
Message-ID: <213532.patch.b34ab436d70b@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/b34ab436d70b085e4c2b9f4b239583ade8cabd31
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../accessibility/talon/wav2letter_0_2.nix          | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/applications/accessibility/talon/wav2letter_0_2.nix b/pkgs/applications/accessibility/talon/wav2letter_0_2.nix
index 6f3284f25613..6ecc470ecad4 100644
--- a/pkgs/applications/accessibility/talon/wav2letter_0_2.nix
+++ b/pkgs/applications/accessibility/talon/wav2letter_0_2.nix
@@ -1,3 +1,16 @@
+/*
+FIXME
+
+find_package(flashlight REQUIRED)
+if (flashlight_FOUND)
+  message(STATUS "flashlight found (include: ${FLASHLIGHT_INCLUDE_DIRS} lib: flashlight::flashlight )")
+  if (NOT TARGET flashlight::Distributed)
+    message(FATAL_ERROR "flashlight must be build in distributed mode for wav2letter++")
+
+-> try a newer version of wav2letter?
+
+*/
+
 { lib
 , stdenv
 , fetchFromGitHub
