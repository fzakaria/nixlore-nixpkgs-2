From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pritunl-client: fix electron client by using electron_24
Date: Mon, 17 Jul 2023 09:46:58 +0000
Message-ID: <243942.patch.a9dcea7ffc42@nixpkgs.nixlore.dev>
In-Reply-To: <243942@nixpkgs.nixlore.dev>
References: <243942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243942/commits/a9dcea7ffc42eba50198736d6c0de77b046483b5
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9396693bd5c0..de6d3a4e2b1f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11776,7 +11776,9 @@ with pkgs;
 
   prettyping = callPackage ../tools/networking/prettyping { };
 
-  pritunl-client = callPackage ../tools/networking/pritunl-client { };
+  pritunl-client = callPackage ../tools/networking/pritunl-client {
+    electron = electron_24;
+  };
 
   pritunl-ssh = callPackage ../tools/networking/pritunl-ssh { };
 
