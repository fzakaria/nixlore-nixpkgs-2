From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] baget: fix package restore errors
Date: Mon, 26 Sep 2022 13:35:39 +0000
Message-ID: <193033.patch.b9f528897f93@nixpkgs.nixlore.dev>
In-Reply-To: <193033@nixpkgs.nixlore.dev>
References: <193033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193033/commits/b9f528897f930fd28d93a75bde512d172a876f2b
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/baget/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/web-apps/baget/default.nix b/pkgs/servers/web-apps/baget/default.nix
index 18176c89bba7..3488794ad6f4 100644
--- a/pkgs/servers/web-apps/baget/default.nix
+++ b/pkgs/servers/web-apps/baget/default.nix
@@ -11,6 +11,15 @@ buildDotnetModule rec {
     sha256 = "S/3CjXB/fBDzxLuQBQB3CKgEkmzUA8ZzzvzXLN8hfBU=";
   };
 
+  postPatch = ''
+    # this fixes NU1605 errors
+    substituteInPlace \
+      src/BaGet.Azure/BaGet.Azure.csproj \
+      --replace \
+      'Include="Microsoft.Azure.Cosmos.Table" Version="1.0.0"' \
+      'Include="Microsoft.Azure.Cosmos.Table" Version="2.0.0-preview"'
+  '';
+
   projectFile = "src/BaGet/BaGet.csproj";
   nugetDeps = ./deps.nix;
 
