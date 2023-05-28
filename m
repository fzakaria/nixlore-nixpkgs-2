From: "Stefan Schroeder" <ondekoza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] ttfsample: init at 0.3.0
Date: Sun, 28 May 2023 18:18:14 +0000
Message-ID: <234661.patch.00cc4d6d7bda@nixpkgs.nixlore.dev>
In-Reply-To: <234661@nixpkgs.nixlore.dev>
References: <234661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234661/commits/00cc4d6d7bda5868773667ab8319cd6495210ec4
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ttfsample/default.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/tools/misc/ttfsample/default.nix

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
