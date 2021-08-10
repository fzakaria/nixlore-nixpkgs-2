From: "ostylk" <ostylk@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conda: invoke bash login shell to source /etc/profile
Date: Tue, 10 Aug 2021 10:43:56 +0000
Message-ID: <133354.patch.3747daf3422a@nixpkgs.nixlore.dev>
In-Reply-To: <133354@nixpkgs.nixlore.dev>
References: <133354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133354/commits/3747daf3422a6ecd1da9ca867e474fd1ddcb9604
X-GitHub-Login: ostylk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `profile` parameter in `buildFHSUserEnv` is used to create an /etc/profile file
which should be sourced by bash. However, the default runScript is a non-login bash
which does not source /etc/profile. Therefore the conda package breaks, as a script
which is required for `conda activate`, is not sourced. Also the installationPath
parameter is ignored as it is setup in the /etc/profile file.
---
 pkgs/tools/package-management/conda/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/package-management/conda/default.nix b/pkgs/tools/package-management/conda/default.nix
index 57b4d17fdfdd..bc11203bb4ae 100644
--- a/pkgs/tools/package-management/conda/default.nix
+++ b/pkgs/tools/package-management/conda/default.nix
@@ -66,6 +66,8 @@ in
       source ${installationPath}/etc/profile.d/conda.sh
     '';
 
+    runScript = "bash -l";
+
     meta = {
       description = "Conda is a package manager for Python";
       homepage = "https://conda.io/";
