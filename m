From: "M Hickford" <mirth.hickford@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-credential-oauth: init at 0.7.0
Date: Tue, 30 May 2023 22:02:01 +0000
Message-ID: <235073.patch.14b416b2fe47@nixpkgs.nixlore.dev>
In-Reply-To: <235073@nixpkgs.nixlore.dev>
References: <235073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235073/commits/14b416b2fe47d095e5f7ebdd21a18237bb9c0b34
X-GitHub-Login: hickford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-credential-oauth/default.nix          | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/applications/version-management/git-credential-oauth/default.nix

diff --git a/pkgs/applications/version-management/git-credential-oauth/default.nix b/pkgs/applications/version-management/git-credential-oauth/default.nix
new file mode 100644
index 000000000000..2d45f8f451a5
--- /dev/null
+++ b/pkgs/applications/version-management/git-credential-oauth/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "git-credential-oauth";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "hickford";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "017bd47edc0dd3057323d8b9ccca008b7ebca7aedf6862b1ebca5e54f5a62496";
+  };
+
+  vendorHash = "sha256-B6BlVnUX4XLT+9EpL63Ht4S8Wo84RsmY99CL+srQfpw=";
+
+  meta = with lib; {
+    description = "Git credential helper that securely authenticates to GitHub, GitLab and BitBucket using OAuth";
+    homepage = "https://github.com/hickford/git-credential-oauth";
+    changelog = "https://github.com/hickford/git-credential-oauth/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = [ maintainers.hickford ];
+  };
+}
