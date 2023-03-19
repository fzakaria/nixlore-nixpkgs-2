From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudhunter: init at 0.7.0
Date: Sun, 19 Mar 2023 13:50:58 +0000
Message-ID: <222016.patch.4b56d3aa5076@nixpkgs.nixlore.dev>
In-Reply-To: <222016@nixpkgs.nixlore.dev>
References: <222016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222016/commits/4b56d3aa5076a07472661f12367c13f426de44dd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cloudhunter/default.nix | 51 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/tools/security/cloudhunter/default.nix

diff --git a/pkgs/tools/security/cloudhunter/default.nix b/pkgs/tools/security/cloudhunter/default.nix
new file mode 100644
index 000000000000..109bd5a9df7a
--- /dev/null
+++ b/pkgs/tools/security/cloudhunter/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "cloudhunter";
+  version = "0.7.0";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "belane";
+    repo = "CloudHunter";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-yRl3x1dboOcoPeKxpUEhDk8OJx1hynEJRHL9/Su8OyA=";
+  };
+
+  postPatch = ''
+    substituteInPlace cloudhunter.py \
+      --replace "'permutations.txt'" "'$out/share/permutations.txt'" \
+      --replace "'resolvers.txt'" "'$out/share/resolvers.txt'"
+  '';
+
+  propagatedBuildInputs = with python3.pkgs; [
+    beautifulsoup4
+    dnspython
+    requests
+    tldextract
+    urllib3
+    xmltodict
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -vD cloudhunter.py $out/bin/cloudhunter
+    install -vD  permutations-big.txt permutations.txt resolvers.txt -t $out/share
+    install -vd $out/${python3.sitePackages}/
+    runHook postInstall
+  '';
+
+  # Project has no tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Cloud bucket scanner";
+    homepage = "https://github.com/belane/CloudHunter";
+    changelog = "https://github.com/belane/CloudHunter/releases/tag/v${version}";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 892bd933dfb5..ba8bd883db4d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3083,6 +3083,8 @@ with pkgs;
 
   cloudfox = callPackage ../tools/security/cloudfox { };
 
+  cloudhunter = callPackage ../tools/security/cloudhunter { };
+
   cloudsmith-cli = callPackage ../development/tools/cloudsmith-cli { };
 
   codeql = callPackage ../development/tools/analysis/codeql { };
