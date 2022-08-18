From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dendrite: disable tests
Date: Thu, 18 Aug 2022 02:41:13 +0000
Message-ID: <187208.patch.d32ceba03a93@nixpkgs.nixlore.dev>
In-Reply-To: <187208@nixpkgs.nixlore.dev>
References: <187208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187208/commits/d32ceba03a938e1730da1abca25c9c971abc19ac
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dendrite/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/dendrite/default.nix b/pkgs/servers/dendrite/default.nix
index 29ddaa0ce956..889b8bd83d12 100644
--- a/pkgs/servers/dendrite/default.nix
+++ b/pkgs/servers/dendrite/default.nix
@@ -14,6 +14,9 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-tgVImIfn1lPTYGXczoAxVta3L+VR0v13KowLIYQ7bwY=";
 
+  # some tests are racy, re-enable once upstream has fixed them
+  doCheck = false;
+
   checkInputs = [
     postgresqlTestHook
     postgresql
