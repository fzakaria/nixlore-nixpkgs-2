From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/os-specific/linux/autosuspend/default.nix
Date: Mon, 04 Oct 2021 21:41:17 +0000
Message-ID: <140532.patch.9e7be48e4018@nixpkgs.nixlore.dev>
In-Reply-To: <140532@nixpkgs.nixlore.dev>
References: <140532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140532/commits/9e7be48e40189a6902ca5f972d219a3ce1a9d265
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/autosuspend/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/autosuspend/default.nix b/pkgs/os-specific/linux/autosuspend/default.nix
index 4eff01a0790b..e9931f0ab7e2 100644
--- a/pkgs/os-specific/linux/autosuspend/default.nix
+++ b/pkgs/os-specific/linux/autosuspend/default.nix
@@ -14,9 +14,7 @@ python3.pkgs.buildPythonApplication rec {
     sha256 = "03qca6avn7bwxcavif7q2nqfzivzp0py7qw3i4hsb28gjrq9nz36";
   };
 
-  # Disable coverage reports (can't send the data)
-
-  preInstall = ''
+  postPatch = ''
     substituteInPlace setup.cfg \
       --replace '--cov-config=setup.cfg' ""
   '';
