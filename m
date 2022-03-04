From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] comitium: init at 1.8.1
Date: Fri, 04 Mar 2022 09:50:37 +0000
Message-ID: <162740.patch.51a90e06929e@nixpkgs.nixlore.dev>
In-Reply-To: <162740@nixpkgs.nixlore.dev>
References: <162740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162740/commits/51a90e06929e113734fe04a6de1074b3e562d99d
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../feedreaders/comitium/default.nix          | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/applications/networking/feedreaders/comitium/default.nix

diff --git a/pkgs/applications/networking/feedreaders/comitium/default.nix b/pkgs/applications/networking/feedreaders/comitium/default.nix
new file mode 100644
index 000000000000..948ef326208e
--- /dev/null
+++ b/pkgs/applications/networking/feedreaders/comitium/default.nix
@@ -0,0 +1,32 @@
+{ buildGoModule, scdoc, fetchurl, lib }:
+
+buildGoModule rec {
+  pname = "comitium";
+  version = "1.8.1";
+
+  src = fetchurl {
+    url = "https://git.nytpu.com/comitium/snapshot/${pname}-${version}.tar.bz2";
+    sha256 = "0xvnv8wmgpyl16vignnf8mfkah6agc5j83nnz04hk7kk1ai0y5j7";
+  };
+
+  nativeBuildInputs = [ scdoc ];
+
+  buildPhase = ''
+    make COMMIT=tarball
+  '';
+
+  installPhase = ''
+    make PREFIX=$out install
+  '';
+
+  doCheck = false;
+  vendorSha256 = "sha256-6xtXTmSqaN2me0kyRk948ASNNtv7P5XBvtv9UWjNHoo=";
+
+  meta = with lib; {
+    description = "Gemini feed aggregator that supports Atom, RSS and Gemini feeds";
+    homepage = "https://git.nytpu.com/comitium/";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ heph2 ];
+    platforms = platforms.linux;
+  };
+}
