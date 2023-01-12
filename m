From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] larynx: test larynx-train in passthru
Date: Thu, 12 Jan 2023 04:30:30 +0000
Message-ID: <210303.patch.3db078df86f6@nixpkgs.nixlore.dev>
In-Reply-To: <210303@nixpkgs.nixlore.dev>
References: <210303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210303/commits/3db078df86f69073d8e0481656c58678d61de79d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/larynx/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/audio/larynx/default.nix b/pkgs/tools/audio/larynx/default.nix
index e0fb72e151a4..34c584363490 100644
--- a/pkgs/tools/audio/larynx/default.nix
+++ b/pkgs/tools/audio/larynx/default.nix
@@ -50,6 +50,10 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    inherit larynx-train;
+  };
+
   meta = with lib; {
     changelog = "https://github.com/rhasspy/larynx2/releases/tag/v${version}";
     description = "A fast, local neural text to speech system";
