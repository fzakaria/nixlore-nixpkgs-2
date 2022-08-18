From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcgroup: 0.42.2 -> 2.0.2
Date: Thu, 18 Aug 2022 11:31:30 +0000
Message-ID: <185260.c1219382149@nixpkgs.nixlore.dev>
In-Reply-To: <185260@nixpkgs.nixlore.dev>
References: <185260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185260#issuecomment-1219382149
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this diff fixes the build:

```
diff --git a/pkgs/os-specific/linux/libcgroup/default.nix b/pkgs/os-specific/linux/libcgroup/default.nix
index fb72be4f69f..715aa690277 100644
--- a/pkgs/os-specific/linux/libcgroup/default.nix
+++ b/pkgs/os-specific/linux/libcgroup/default.nix
@@ -8,7 +8,8 @@ stdenv.mkDerivation rec {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "0bw2xsmkpaj1qgv0kgmyp4yhfrknh4l497i00ndk74bjajj09pjr";
+    hash = "sha256-o9eXbsgtGhODEbpbEn30RbYfYpXo6xkU5ptU1och5tU=";
+    fetchSubmodules = true;
   };
 
   buildInputs = [ pam bison flex ];
```
