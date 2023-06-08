From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mermaid-filter: init at 1.4.6
Date: Thu, 08 Jun 2023 14:18:27 +0000
Message-ID: <236667.patch.0de6d03421dc@nixpkgs.nixlore.dev>
In-Reply-To: <236667@nixpkgs.nixlore.dev>
References: <236667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236667/commits/0de6d03421dc92b64e2c75211036e2891dcc3109
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mermaid-filter/default.nix | 39 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/tools/misc/mermaid-filter/default.nix

diff --git a/pkgs/tools/misc/mermaid-filter/default.nix b/pkgs/tools/misc/mermaid-filter/default.nix
new file mode 100644
index 000000000000..fd9d537dec4e
--- /dev/null
+++ b/pkgs/tools/misc/mermaid-filter/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+, makeWrapper
+, chromium
+}:
+
+buildNpmPackage rec {
+  pname = "mermaid-filter";
+  version = "1.4.6";
+
+  src = fetchFromGitHub {
+    owner = "raghur";
+    repo = "mermaid-filter";
+    rev = "v${version}";
+    hash = "sha256-5MKiUeiqEeWicOIdqOJ22x3VswYKiK4RSxZRzJntO6M=";
+  };
+
+  npmDepsHash = "sha256-pnylo3dPgj7aD5czTWSV+uP5Cj8rVAsjZYoJ/WPRuuc=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  env.PUPPETEER_SKIP_CHROMIUM_DOWNLOAD = 1;
+
+  dontNpmBuild = true;
+
+  postInstall = ''
+    wrapProgram $out/bin/mermaid-filter \
+      --set PUPPETEER_EXECUTABLE_PATH ${chromium}/bin/chromium
+  '';
+
+  meta = with lib; {
+    description = "Pandoc filter for creating diagrams in mermaid syntax blocks in markdown docs";
+    homepage = "https://github.com/raghur/mermaid-filter";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ ners ];
+    platforms = chromium.meta.platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b367984fe4b8..6d403477c994 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -889,6 +889,8 @@ with pkgs;
 
   mangal = callPackage ../applications/misc/mangal { };
 
+  mermaid-filter = callPackage ../tools/misc/mermaid-filter { };
+
   graphw00f = callPackage ../tools/security/graphw00f { };
 
   opendrop = python3Packages.callPackage ../tools/networking/opendrop { };
