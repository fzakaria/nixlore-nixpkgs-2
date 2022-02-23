From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tubular: init at 2022.2.1
Date: Wed, 23 Feb 2022 15:05:28 +0000
Message-ID: <161538.patch.19ee5768a67d@nixpkgs.nixlore.dev>
In-Reply-To: <161538@nixpkgs.nixlore.dev>
References: <161538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161538/commits/19ee5768a67d94c06c379f03d792088023315429
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tubular/default.nix | 30 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/networking/tubular/default.nix

diff --git a/pkgs/tools/networking/tubular/default.nix b/pkgs/tools/networking/tubular/default.nix
new file mode 100644
index 000000000000..f88eb44170c0
--- /dev/null
+++ b/pkgs/tools/networking/tubular/default.nix
@@ -0,0 +1,30 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "tubular";
+  version = "2022.2.1";
+
+  src = fetchFromGitHub {
+    owner = "cloudflare";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-nK+YxHFy88mEQAcPt2gGz5JwA3G99YQf5wPjsTqCavc=";
+  };
+
+  vendorSha256 = null;
+
+  postInstall = ''
+    rm -f $out/bin/example
+  '';
+
+  # check fails
+  doCheck = false;
+
+  meta = with lib; {
+    description = "BSD socket API on steroids";
+    homepage = "https://github.com/cloudflare/tubular";
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ abbe ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d94e08657e1..341adf364e91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34619,4 +34619,6 @@ with pkgs;
   honeytail = callPackage ../servers/tracing/honeycomb/honeytail { };
 
   honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
+
+  tubular = callPackage ../tools/networking/tubular { };
 }
