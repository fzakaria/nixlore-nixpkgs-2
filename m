From: "Stefan Schroeder" <ondekoza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] New package tools/misc/ttfsample incl new maintainer
Date: Sun, 28 May 2023 18:18:08 +0000
Message-ID: <234661.patch.d511253718c8@nixpkgs.nixlore.dev>
In-Reply-To: <234661@nixpkgs.nixlore.dev>
References: <234661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234661/commits/d511253718c88e252bf1addf1d065b83b9e4d575
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  6 ++++++
 pkgs/tools/misc/ttfsample/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 3 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/misc/ttfsample/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 93ffb6426502..8d100e16f1ee 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15026,6 +15026,12 @@
     githubId = 203168;
     name = "Stefan Fehrenbach";
   };
+  stefanschroeder = {
+    email = "ondekoza@gmail.com";
+    github = "StefanSchroeder";
+    githubId = 1130199;
+    name = "Stefan Schroeder";
+  };
   stehessel = {
     email = "stephan@stehessel.de";
     github = "stehessel";
diff --git a/pkgs/tools/misc/ttfsample/default.nix b/pkgs/tools/misc/ttfsample/default.nix
new file mode 100644
index 000000000000..614b0ddfcfdb
--- /dev/null
+++ b/pkgs/tools/misc/ttfsample/default.nix
@@ -0,0 +1,22 @@
+{ buildGoModule , fetchFromGitHub , lib
+}:
+buildGoModule rec {
+	pname = "ttfsample";
+	version = "0.3.0";
+
+	src = fetchFromGitHub {
+		owner = "StefanSchroeder";
+		repo = "ttfsample";
+		rev = "${version}";
+		sha256 = "sha256-qB6n0xaBvjmBOOId4SLjc5Oi59DbtvLdSUw98AZcn0o=";
+
+	};
+	vendorSha256 = "sha256-7kse3MYIj3Q0WL/fgR6TFmMGNQUSKuJM7+IqB83rwFY=";
+	meta = with lib; {
+		description = "Create images of fonts";
+		homepage = "https://github.com/StefanSchroeder/ttfsample";
+		license = licenses.mit;
+		maintainers = with maintainers; [ stefanschroeder ];
+		mainProgram = "ttfsample";
+	};
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8cca9cc6d83d..d91c45da870b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1749,6 +1749,8 @@ with pkgs;
 
   ttchat = callPackage ../tools/misc/ttchat { };
 
+  ttfsample = callPackage ../tools/misc/ttfsample { };
+
   ukmm = callPackage ../tools/games/ukmm { };
 
   unflac = callPackage ../tools/audio/unflac { };
