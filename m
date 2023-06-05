From: "Rouven Seifert" <rouven@rfive.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pww: init at 0.0.6
Date: Mon, 05 Jun 2023 11:32:04 +0000
Message-ID: <236075.patch.f7aaef709a92@nixpkgs.nixlore.dev>
In-Reply-To: <236075@nixpkgs.nixlore.dev>
References: <236075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236075/commits/f7aaef709a92d85129a3e90ade9c634da99a02fc
X-GitHub-Login: rouven0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/pww/default.nix | 35 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/wayland/pww/default.nix

diff --git a/pkgs/tools/wayland/pww/default.nix b/pkgs/tools/wayland/pww/default.nix
new file mode 100644
index 000000000000..47ec2667b4aa
--- /dev/null
+++ b/pkgs/tools/wayland/pww/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildGoModule
+, makeWrapper
+, fetchFromGitHub
+, playerctl
+}:
+buildGoModule rec {
+  pname = "pww";
+  version = "0.0.6";
+
+  src = fetchFromGitHub {
+    owner = "abenz1267";
+    repo = "pww";
+    rev = "v${version}";
+    hash = "sha256-nqNSzipOa0gj9qF49f/1R5QZMSY9xmjBnAVkiXdrSa4=";
+  };
+
+  vendorSha256 = "sha256-3PnXB8AfZtgmYEPJuh0fwvG38dtngoS/lxyx3H+rvFs=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/${pname} \
+      --prefix PATH : "${lib.makeBinPath [ playerctl ]}"
+  '';
+
+  meta = with lib; {
+    description = "Utility wrapper around playerctl";
+    homepage = "https://github.com/abenz1267/pww";
+    changelog = "https://github.com/abenz1267/pww/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ therealr5 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6089c2a28597..1a610f5abc48 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4380,6 +4380,8 @@ with pkgs;
 
   oguri = callPackage  ../tools/wayland/oguri { };
 
+  pww = callPackage ../tools/wayland/pww { };
+
   shikane = callPackage ../tools/wayland/shikane { };
 
   shotman = callPackage ../tools/wayland/shotman { };
