From: "David Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rasdaemon: init at 0.6.7.
Date: Tue, 19 Oct 2021 06:56:22 +0000
Message-ID: <142181.patch.9242e34bd06d@nixpkgs.nixlore.dev>
In-Reply-To: <142181@nixpkgs.nixlore.dev>
References: <142181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142181/commits/9242e34bd06d51e86dd3fad2221d80506b5d6871
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Anderson <dave@natulte.net>
---
 pkgs/os-specific/linux/rasdaemon/default.nix | 34 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/os-specific/linux/rasdaemon/default.nix

diff --git a/pkgs/os-specific/linux/rasdaemon/default.nix b/pkgs/os-specific/linux/rasdaemon/default.nix
new file mode 100644
index 000000000000..5017dc3dd3f3
--- /dev/null
+++ b/pkgs/os-specific/linux/rasdaemon/default.nix
@@ -0,0 +1,34 @@
+{ lib, fetchgit, stdenv, perl, autoreconfHook, ... }:
+stdenv.mkDerivation rec {
+  pname = "rasdaemon";
+  version = "0.6.7";
+
+  src = fetchgit {
+    url = "git://git.infradead.org/users/mchehab/rasdaemon.git";
+    rev = "v${version}";
+    sha256 = "sha256-vyUDwqDe+HD4mka6smdQuVSM5U9uMv/TrfHkyqVJMIo=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [ perl ];
+  postPatch = ''
+    substituteInPlace util/ras-mc-ctl.in --replace @sysconfdir@ $out/etc
+  '';
+  configureFlags = [ "--sysconfdir=$(out)/etc" ];
+
+  meta = with lib; {
+    description = "a RAS (Reliability, Availability and Serviceability) logging tool";
+    longDescription = ''
+      Rasdaemon is a RAS (Reliability, Availability and
+      Serviceability) logging tool. It records memory errors, using
+      the EDAC tracing events. EDAC is a Linux kernel subsystem with
+      handles detection of ECC errors from memory controllers for most
+      chipsets on i386 and x86_64 architectures. EDAC drivers for
+      other architectures like arm also exists.
+    '';
+    homepage = "https://git.infradead.org/users/mchehab/rasdaemon.git";
+    maintainers = with maintainers; [ danderson ];
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9752efd364ae..fabe695dff7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8780,6 +8780,8 @@ with pkgs;
 
   rarian = callPackage ../development/libraries/rarian { };
 
+  rasdaemon = callPackage ../os-specific/linux/rasdaemon { };
+
   ratools = callPackage ../tools/networking/ratools { };
 
   rawdog = callPackage ../applications/networking/feedreaders/rawdog { };
