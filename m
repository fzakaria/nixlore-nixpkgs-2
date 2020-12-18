From: "Gaelan Steele" <gbs@canishe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix: enable strictDeps.
Date: Fri, 18 Dec 2020 19:07:03 +0000
Message-ID: <107163.patch.685f2f15f834@nixpkgs.nixlore.dev>
In-Reply-To: <107163@nixpkgs.nixlore.dev>
References: <107163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107163/commits/685f2f15f83445e2b8bda16f3812253a7fc6d3aa
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 84fc3bee5b74..55f60fc1f424 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -39,6 +39,8 @@ common =
 
       outputs = [ "out" "dev" "man" "doc" ];
 
+      strictDeps = true;
+
       nativeBuildInputs =
         [ pkgconfig ]
         ++ lib.optionals is24
