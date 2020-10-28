From: "Redvers Davies" <red@infect.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eyewitness: init at v20201021.1
Date: Wed, 28 Oct 2020 03:27:15 +0000
Message-ID: <101893.patch.f95be690d278@nixpkgs.nixlore.dev>
In-Reply-To: <101893@nixpkgs.nixlore.dev>
References: <101893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101893/commits/f95be690d278a349a6a4d93ef7027db948d104f6
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/eyewitness/default.nix | 56 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/tools/security/eyewitness/default.nix

diff --git a/pkgs/tools/security/eyewitness/default.nix b/pkgs/tools/security/eyewitness/default.nix
new file mode 100644
index 000000000000..137195ca4e5d
--- /dev/null
+++ b/pkgs/tools/security/eyewitness/default.nix
@@ -0,0 +1,56 @@
+{ stdenv
+, fetchFromGitHub
+, firefox
+, geckodriver
+, xorg
+, python37
+, python37Packages
+}:
+
+stdenv.mkDerivation rec {
+  pname = "eyewitness";
+  version = "v20201021.1";
+
+  src = fetchFromGitHub {
+    owner = "FortyNorthSecurity";
+    repo = "EyeWitness";
+    rev = version;
+    sha256 = "16ayiklgf9d1sq8phsfpg1kjs40y4dpwzgwgx8vy2n32ckqv8f6i";
+  };
+
+  # These _are_ runtime, not buildtime dependencies. EyeWitness functions by
+  # executing firefox in Xvfb so have a somewhat 'heavy' dependency tree.
+  #
+  # After EyeWitness finishes processing, firefox and Xvfb are terminated.
+  propagatedBuildInputs = [
+    firefox
+    geckodriver
+    xorg.xorgserver
+    python37
+    python37Packages.pip
+    python37Packages.netaddr
+    python37Packages.selenium
+    python37Packages.fuzzywuzzy
+    python37Packages.virtual-display
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/
+    mv Python bin
+    cp -r bin $out/bin
+
+    runHook postInstall
+  '';
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Headless process to take screenshots of websites, capture header info, identify default credentials if known";
+    homepage = "https://github.com/FortyNorthSecurity/EyeWitness";
+    maintainers = with maintainers; [ redvers ];
+    platforms = platforms.linux;
+    license = licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ccc5cdc5ec8d..59547c0c32b4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3496,6 +3496,8 @@ in
 
   epubcheck = callPackage ../tools/text/epubcheck { };
 
+  eyewitness = callPackage ../tools/security/eyewitness { };
+
   luckybackup = libsForQt5.callPackage ../tools/backup/luckybackup {
     ssh = openssh;
   };
