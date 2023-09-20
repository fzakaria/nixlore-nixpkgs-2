From: "Thibault Gagnaux" <thibault.gagnaux@bit.admin.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] lemminx: init at 0.27.0
Date: Wed, 20 Sep 2023 05:33:22 +0000
Message-ID: <256243.patch.8146feabcaf2@nixpkgs.nixlore.dev>
In-Reply-To: <256243@nixpkgs.nixlore.dev>
References: <256243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256243/commits/8146feabcaf289c626ec2c08ec08d1c46ddc2452
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../language-servers/lemminx/default.nix      | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/tools/language-servers/lemminx/default.nix

diff --git a/pkgs/development/tools/language-servers/lemminx/default.nix b/pkgs/development/tools/language-servers/lemminx/default.nix
new file mode 100644
index 000000000000..e7d90716bdb3
--- /dev/null
+++ b/pkgs/development/tools/language-servers/lemminx/default.nix
@@ -0,0 +1,49 @@
+{
+  lib, fetchFromGitHub, makeWrapper, jre, maven
+}:
+
+maven.buildMavenPackage rec {
+  pname = "lemminx";
+  version = "0.27.0";
+
+  src = fetchFromGitHub {
+    owner = "eclipse";
+    repo = "lemminx";
+    rev = version;
+
+    hash = "sha256-8pHTfncM7N+IGB6NHQOZBqBKs6xKol9pvLDAbKTpPw4=";
+  };
+
+  mvnHash = "sha256-PVWqqdNiKc6anYYF8v5PaB/HfIcJI/3FFqxS4AERWXg=";
+
+  buildOffline = true;
+  mvnDepsParameters = "-Dmaven.gitcommitid.skip=true";
+  mvnParameters = "-Dmaven.gitcommitid.skip=true -DskipTests";
+  #manualMvnArtifactIds = [
+  #  "org.apache.maven.surefire:surefire-junit-platform:3.1.2"
+  #  "org.junit.platform:junit-platform-launcher:1.9.3"
+  #];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share
+    ls org.eclipse.lemminx/target
+    install -Dm644 org.eclipse.lemminx/target/org.eclipse.lemminx-uber.jar \
+      $out/share
+
+    makeWrapper ${jre}/bin/java $out/bin/lemminx \
+      --add-flags "-jar $out/share/org.eclipse.lemminx-uber.jar"
+
+    runHook postInstall
+  '';
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  meta = with lib; {
+    description = "XML Language Server";
+    homepage = "https://github.com/eclipse/lemminx";
+    license = licenses.epl20;
+    maintainers = with maintainers; [ tricktron ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9cf0a108884c..1e142b8e152e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10347,6 +10347,8 @@ with pkgs;
 
   leela = callPackage ../tools/graphics/leela { };
 
+  lemminx = callPackage ../development/tools/language-servers/lemminx { };
+
   lemmeknow = callPackage ../tools/misc/lemmeknow { };
 
   lemmy-help = callPackage ../tools/misc/lemmy-help { };
