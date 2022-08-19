From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dendrite: disable tests
Date: Fri, 19 Aug 2022 21:55:37 +0000
Message-ID: <187519.patch.df4e0c3e64ed@nixpkgs.nixlore.dev>
In-Reply-To: <187519@nixpkgs.nixlore.dev>
References: <187519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187519/commits/df4e0c3e64ed365b3faf1fd3ac9a18f163818eda
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dendrite/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/dendrite/default.nix b/pkgs/servers/dendrite/default.nix
index 01531568bc8b..0bcb47357dac 100644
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
