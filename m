From: "Dmitriy Nikiforov" <tuningiposadka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] xmrig-cuda: add MrFoxPro to maintainers
Date: Wed, 05 Apr 2023 18:07:02 +0000
Message-ID: <224848.patch.6e4ff79ce0c0@nixpkgs.nixlore.dev>
In-Reply-To: <224848@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848/commits/6e4ff79ce0c04f581d68ebabafb72a2d1a35cc82
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             | 6 ++++++
 pkgs/applications/misc/xmrig/xmrig-cuda.nix | 8 ++++++++
 2 files changed, 14 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f6fe80e2f422..f5d3321d35a7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10584,6 +10584,12 @@
     githubId = 254443;
     name = "Mathieu Rene";
   };
+  mrfoxpro = {
+    email = "tuningiposadka@gmail.com";
+    github = "MrFoxPro";
+    name = "Dmitriy Nikiforov";
+    githubId = 17229619;
+  };
   mrfreezeex = {
     email = "arthur@cri.epita.fr";
     github = "MrFreezeex";
diff --git a/pkgs/applications/misc/xmrig/xmrig-cuda.nix b/pkgs/applications/misc/xmrig/xmrig-cuda.nix
index 66e9dd5b70a3..f53c62710824 100644
--- a/pkgs/applications/misc/xmrig/xmrig-cuda.nix
+++ b/pkgs/applications/misc/xmrig/xmrig-cuda.nix
@@ -51,4 +51,12 @@ backendStdenv.mkDerivation rec {
   installPhase = ''
     install -Dm644 libxmrig-cuda.so $out/lib/libxmrig-cuda.so
   '';
+
+  meta = with lib; {
+    description = "CUDA library for XMRig";
+    homepage = "https://github.com/xmrig/xmrig-cuda";
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ mrfoxpro ];
+  };
 }
