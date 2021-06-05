From: "Victor Freire" <victor@freire.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnetPackages.YamlDotNet: 11.1.1
Date: Sat, 05 Jun 2021 18:02:13 +0000
Message-ID: <125827.patch.a62c4253b478@nixpkgs.nixlore.dev>
In-Reply-To: <125827@nixpkgs.nixlore.dev>
References: <125827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125827/commits/a62c4253b4788f806abfef27a2c20f845a98e09c
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/dotnet-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
index 7b25818dcef9..bc19cf245b41 100644
--- a/pkgs/top-level/dotnet-packages.nix
+++ b/pkgs/top-level/dotnet-packages.nix
@@ -977,4 +977,18 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
     };
   };
 
+  YamlDotNet = fetchNuGet {
+    baseName = "YamlDotNet";
+    version = "11.1.1";
+    sha256 = "rwZ/QyDVrN3wGrEYKY3QY5Xqo2Tp3FkR6dh4QrC+QS0=";
+    outputFiles = [ "lib/*" ];
+
+    meta = with lib; {
+      description = "YamlDotNet is a .NET library for YAML";
+      homepage = "https://github.com/aaubry/YamlDotNet";
+      license = licenses.mit;
+      maintainers = [ maintainers.ratsclub ];
+    };
+  };
+
 }; in self
