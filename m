From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meson: patch for not hard failing on potitional arguments passed to i18n.merge_file
Date: Wed, 16 Mar 2022 10:00:49 +0000
Message-ID: <164400.patch.d40253b33cac@nixpkgs.nixlore.dev>
In-Reply-To: <164400@nixpkgs.nixlore.dev>
References: <164400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164400/commits/d40253b33cace4bf01b79920eaeb6b09a2f79fc6
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/meson/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
index 32710ebebfd7..dbe8ff4fd915 100644
--- a/pkgs/development/tools/build-managers/meson/default.nix
+++ b/pkgs/development/tools/build-managers/meson/default.nix
@@ -57,6 +57,12 @@ python3.pkgs.buildPythonApplication rec {
     # unsandboxed non-NixOS builds, see:
     # https://github.com/NixOS/nixpkgs/issues/86131#issuecomment-711051774
     ./boost-Do-not-add-system-paths-on-nix.patch
+
+    # i18n: merge_file() deprecate positional arguments instead of a hardfail
+    (fetchpatch {
+      url = "https://github.com/mesonbuild/meson/commit/022c0357ae4cd6c1d7e9a0f3a2672ba410a71fa2.patch";
+      sha256 = "sha256-tKiInBIA6gPifHuNAh5ARsPGtyEajfCInN8wDwAzWlw=";
+    })
   ];
 
   setupHook = ./setup-hook.sh;
