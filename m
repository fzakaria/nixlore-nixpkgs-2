From: "Yorwba" <yorwb4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] hts-voice-nitech-jp-atr503-m001: init at 1.05
Date: Tue, 29 Nov 2022 14:16:18 +0000
Message-ID: <203607.patch.a9f96e7e4e20@nixpkgs.nixlore.dev>
In-Reply-To: <203607@nixpkgs.nixlore.dev>
References: <203607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203607/commits/a9f96e7e4e20e65ae21f1a19f799648f7a71a3ec
X-GitHub-Login: Yorwba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ht/hts-voice-nitech-jp-atr503-m001/package.nix

diff --git a/pkgs/by-name/ht/hts-voice-nitech-jp-atr503-m001/package.nix b/pkgs/by-name/ht/hts-voice-nitech-jp-atr503-m001/package.nix
new file mode 100644
index 000000000000..c2d808e89719
--- /dev/null
+++ b/pkgs/by-name/ht/hts-voice-nitech-jp-atr503-m001/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "hts-voice-nitech-jp-atr503-m001";
+  version = "1.05";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/open-jtalk/HTS%20voice/hts_voice_nitech_jp_atr503_m001-${version}/hts_voice_nitech_jp_atr503_m001-${version}.tar.gz";
+    sha256 = "sha256-LlVciEgiZ7KTHH28fswOPfFA1vaPyROqSCLzNsngrfw=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/hts-voice
+    cp nitech_jp_atr503_m001.htsvoice $out/share/hts-voice/
+  '';
+
+  meta = with lib; {
+    description = "Japanese male voice data for Open JTalk";
+    homepage = "https://open-jtalk.sourceforge.net/";
+    license = licenses.cc-by-30;
+    maintainers = with maintainers; [ yorwba ];
+  };
+}
