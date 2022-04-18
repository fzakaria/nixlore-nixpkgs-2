From: "ppom" <ppom@ppom.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fail2ban: add pyinotify support
Date: Mon, 18 Apr 2022 00:18:01 +0000
Message-ID: <169132.patch.ed9238b67fe5@nixpkgs.nixlore.dev>
In-Reply-To: <169132@nixpkgs.nixlore.dev>
References: <169132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169132/commits/ed9238b67fe5104a9d9bf3ac95ec349de6956ebf
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/fail2ban/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/fail2ban/default.nix b/pkgs/tools/security/fail2ban/default.nix
index 6c3fb0727091..62bc16f6a414 100644
--- a/pkgs/tools/security/fail2ban/default.nix
+++ b/pkgs/tools/security/fail2ban/default.nix
@@ -17,6 +17,7 @@ python3.pkgs.buildPythonApplication rec {
   pythonPath = with python3.pkgs;
     lib.optionals stdenv.isLinux [
       systemd
+      pyinotify
     ];
 
   patches = [
