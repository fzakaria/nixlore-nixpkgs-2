From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/66] python3Packages.datalad-core: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:13:00 +0000
Message-ID: <601992.patch.6e9d947a575a@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/6e9d947a575aa827794bfd466801f53d1979692a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datalad-core/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/datalad-core/default.nix b/pkgs/development/python-modules/datalad-core/default.nix
index 462f0638334f..2843eb10565b 100644
--- a/pkgs/development/python-modules/datalad-core/default.nix
+++ b/pkgs/development/python-modules/datalad-core/default.nix
@@ -47,6 +47,9 @@ buildPythonPackage (finalAttrs: {
     annex = [ git-annex ];
   };
 
+  # Tests use ports on localhost
+  __darwinAllowLocalNetworking = true;
+
   disabledTests = [
     "test_call_annex_json_lines"
     "test_call_git_oneline"
