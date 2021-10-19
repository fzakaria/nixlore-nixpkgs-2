From: "GKasparov" <mizozahr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/31] picom-next: add picom-next.nix
Date: Tue, 19 Oct 2021 05:14:22 +0000
Message-ID: <142171.patch.bf223848e311@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171/commits/bf223848e3116f52cb82062aef6130aa597d87a3
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/picom/picom-next.nix             | 12 ++++++++++++
 1 file changed, 12 insertions(+)
 create mode 100644 pkgs/applications/window-managers/picom/picom-next.nix

diff --git a/pkgs/applications/window-managers/picom/picom-next.nix b/pkgs/applications/window-managers/picom/picom-next.nix
new file mode 100644
index 000000000000..1adb79260e95
--- /dev/null
+++ b/pkgs/applications/window-managers/picom/picom-next.nix
@@ -0,0 +1,12 @@
+picom.overrideAttrs (oldAttrs: rec {
+  pname = "picom-next";
+    version = "unstable-2021-11-01";
+    src = fetchFromGitHub {
+      owner = "yshui";
+      repo = "picom";
+      rev = "fade045eadf171d2c732820d6ebde7d1943a1397";
+      sha256 = "fPiLZ63+Bw5VCxVNqj9i5had2YLa+jFMMf85MYdqvHU=";
+      };
+    meta.maintainers = with maintainers; oldAttrs.maintainers ++ [ GKasparov ];
+  })
+
