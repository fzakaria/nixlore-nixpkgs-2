From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pomodoro: init at 0.1.0
Date: Wed, 06 Apr 2022 19:31:38 +0000
Message-ID: <167569.patch.40b6251c318d@nixpkgs.nixlore.dev>
In-Reply-To: <167569@nixpkgs.nixlore.dev>
References: <167569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167569/commits/40b6251c318d301e0110f8fcec111e04b2d6a69e
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no tag/release on GH, but cargho.toml carries a version number.
---
 pkgs/applications/misc/pomodoro/default.nix | 25 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/misc/pomodoro/default.nix

diff --git a/pkgs/applications/misc/pomodoro/default.nix b/pkgs/applications/misc/pomodoro/default.nix
new file mode 100644
index 000000000000..99c9c8ef473e
--- /dev/null
+++ b/pkgs/applications/misc/pomodoro/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchFromGitHub, rustPlatform }:
+
+let
+  pname = "pomodoro";
+  version = "0.1.0-git";
+in
+rustPlatform.buildRustPackage {
+  inherit pname;
+  inherit version;
+  src = fetchFromGitHub {
+    owner = "SanderJSA";
+    repo = pname;
+    rev = "c833b9551ed0b09e311cdb369cc8226c5b9cac6a";
+    sha256 = "0x5apv5q0dhjrmjrmfzclsgd3ynyjd68llyk2yad8wa9hpanl3b4";
+  };
+
+  cargoSha256 = "0nwf2f6xywirz70kr5xxly5rbp493idfsv8y7bqgnwrp9y63v2q8";
+
+  meta = with lib; {
+    description = "A simple CLI pomodoro timer using desktop notifications written in Rust";
+    homepage = "https://github.com/SanderJSA/Pomodoro";
+    license = licenses.mit;
+    maintainers = with maintainers; [ wamserma ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e69fa48b8fe9..d8e635f1c66a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28555,6 +28555,8 @@ with pkgs;
     electron = electron_9;
   };
 
+  pomodoro = callPackage ../applications/misc/pomodoro { };
+
   pond = callPackage ../applications/networking/instant-messengers/pond { };
 
   ponymix = callPackage ../applications/audio/ponymix { };
