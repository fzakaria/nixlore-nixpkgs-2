From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mercurial: skip a flaky test for busy CI
Date: Mon, 14 Mar 2022 16:02:07 +0000
Message-ID: <164130.patch.370489bc90ea@nixpkgs.nixlore.dev>
In-Reply-To: <164130@nixpkgs.nixlore.dev>
References: <164130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164130/commits/370489bc90ea9fdd4a80aef84fe1a593f8df3bdc
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/mercurial/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
index 02103964ef48..c325e66745f1 100644
--- a/pkgs/applications/version-management/mercurial/default.nix
+++ b/pkgs/applications/version-management/mercurial/default.nix
@@ -165,6 +165,9 @@ let
 
     # doesn't like the extra setlocale warnings emitted by our bash wrappers
     test-locale.t
+
+    # tricky and flaky on busy machines
+    test-racy-mutations.t
     EOF
 
     export HGTEST_REAL_HG="${mercurial}/bin/hg"
