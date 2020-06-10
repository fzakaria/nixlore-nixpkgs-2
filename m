From: "tv" <tv@krebsco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-red: init at unstable-2019-04-04
Date: Wed, 10 Jun 2020 09:39:04 +0000
Message-ID: <90035.patch.e511f30d02c5@nixpkgs.nixlore.dev>
In-Reply-To: <90035@nixpkgs.nixlore.dev>
References: <90035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90035/commits/e511f30d02c53558a42bf07d7e56de8a9ae29411
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/red/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/tools/admin/red/default.nix

diff --git a/pkgs/tools/admin/red/default.nix b/pkgs/tools/admin/red/default.nix
new file mode 100644
index 000000000000..989b5c5e642f
--- /dev/null
+++ b/pkgs/tools/admin/red/default.nix
@@ -0,0 +1,23 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+
+buildGoModule {
+  pname = "red";
+  version = "unstable-2019-04-04";
+
+  src = fetchFromGitHub {
+    owner = "antonmedv";
+    repo = "red";
+    rev = "0bfb499760f391d09c6addec2527b0f77eaacdd6";
+    sha256 = "0i8f8ih3z97zzbkjkwy4y8z75izm1fscq0rr1g77q7z3kz1lrgrx";
+  };
+
+  vendorSha256 = "0640x6p5hi7yp001cw13z5a17bi9vgd3gij5fxa1y06d3848cv7l";
+
+  meta = {
+    description = "Terminal log analysis tools";
+    homepage = "https://github.com/antonmedv/red";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.tv ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b487de74d0ac..5f6f02b6ba29 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6264,6 +6264,8 @@ in
 
   read-edid = callPackage ../os-specific/linux/read-edid { };
 
+  go-red = callPackage ../tools/admin/red { };
+
   redir = callPackage ../tools/networking/redir { };
 
   # failed to build websocket-driver gem with ruby 2.6, so sticking to 2.5 for now
