From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] https://github.com/NixOS/nixpkgs/pull/224893#pullrequestreview-1375521876
Date: Wed, 05 Apr 2023 22:50:53 +0000
Message-ID: <224893.patch.579b812b0e03@nixpkgs.nixlore.dev>
In-Reply-To: <224893@nixpkgs.nixlore.dev>
References: <224893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224893/commits/579b812b0e0395d10aa55507e2f6c2e0763fb565
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default-crate-overrides.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index a0e3c8fabea0..ce8217b403e6 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -88,10 +88,11 @@ in
   };
 
   evdev-sys = attrs: {
-    nativeBuildInputs =
-      [ pkg-config
-        python3 autoconf automake libtool  # used only if HOST!=TARGET
-      ];
+    nativeBuildInputs = [
+      pkg-config
+    ] ++ lib.optionals (stdenv.buildPlatform.config != stdenv.hostPlatform.config) [
+      python3 autoconf automake libtool
+    ];
     buildInputs = [ libevdev ];
 
     # This prevents libevdev's build.rs from trying to `git fetch` when HOST!=TARGET
