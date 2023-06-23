From: "purepani" <pani0028@umn.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pianoteq: add standard-6, standard-7 and standard-8
Date: Fri, 23 Jun 2023 18:50:58 +0000
Message-ID: <239431.patch.48f0a5c7451e@nixpkgs.nixlore.dev>
In-Reply-To: <239431@nixpkgs.nixlore.dev>
References: <239431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239431/commits/48f0a5c7451e2bdd72f4f8e364aac26ba1108caa
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pianoteq/default.nix | 27 ++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/applications/audio/pianoteq/default.nix b/pkgs/applications/audio/pianoteq/default.nix
index 364944e533c3..7f4ffff2563e 100644
--- a/pkgs/applications/audio/pianoteq/default.nix
+++ b/pkgs/applications/audio/pianoteq/default.nix
@@ -199,5 +199,32 @@ in {
       sha256 = "05w7sv9v38r6ljz9xai816w5z2qqwx88hcfjm241fvgbs54125hx";
     };
   };
+  standard-6 = mkPianoteq rec {
+    name = "standard-6";
+    version = "6.7.3";
+    archdir = if (stdenv.hostPlatform.system == "aarch64-linux") then throw "Pianoteq standard-6 is not supported on aarch64-linux" else "amd64";
+    src = fetchPianoteqWithLogin {
+      name = "pianoteq_linux_v${versionForFile version}.7z";
+      sha256 = "u6ZNpmHFVOk+r+6Q8OURSfAi41cxMoDvaEXrTtHEAVY=";
+    };
+  };
+
+  standard-7 = mkPianoteq rec {
+    name = "standard-7";
+    version = "7.5.4";
+    src = fetchPianoteqWithLogin {
+      name = "pianoteq_linux_v${versionForFile version}.7z";
+      sha256 = "TA9CiuT21fQedlMUGz7bNNxYun5ArmRjvIxjOGqXDCs=";
+    };
+  };
+
+  standard-8 = mkPianoteq rec {
+    name = "standard-8";
+    version = "8.1.1";
+    src = fetchPianoteqWithLogin {
+      name = "pianoteq_linux_v${versionForFile version}.7z";
+      sha256 = "vWvo+ctJ0yN6XeJZZVhA3Ul9eWJWAh7Qo54w0TpOiVw=";
+    };
+  };
   # TODO other paid binaries, I don't own that so I don't know their hash.
 }
