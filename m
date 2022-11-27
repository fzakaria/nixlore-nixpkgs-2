From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element: mark broken on darwin
Date: Sun, 27 Nov 2022 22:31:01 +0000
Message-ID: <203360.patch.9737f0cd7fc1@nixpkgs.nixlore.dev>
In-Reply-To: <203360@nixpkgs.nixlore.dev>
References: <203360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203360/commits/9737f0cd7fc1379e79f8793bc52b85b3a40da6a2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/chemistry/element/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/chemistry/element/default.nix b/pkgs/applications/science/chemistry/element/default.nix
index c9c609f4b8f2..d5f928a9a486 100644
--- a/pkgs/applications/science/chemistry/element/default.nix
+++ b/pkgs/applications/science/chemistry/element/default.nix
@@ -18,5 +18,7 @@ buildGoModule rec {
     homepage = "https://github.com/gennaro-tedesco/element";
     license = licenses.asl20;
     maintainers = [ maintainers.j0hax ];
+    # needs golang.org/x/sys bump
+    broken = stdenv.isDarwin;
   };
 }
