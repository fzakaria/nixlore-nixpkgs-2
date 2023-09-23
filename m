From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] baboossh: patch support for paramiko 3.3.1
Date: Sat, 23 Sep 2023 01:18:37 +0000
Message-ID: <256796.patch.f4369736f074@nixpkgs.nixlore.dev>
In-Reply-To: <256796@nixpkgs.nixlore.dev>
References: <256796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256796/commits/f4369736f0742ef99037c2e63ed534c76f29d13d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/baboossh/default.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/tools/security/baboossh/default.nix b/pkgs/tools/security/baboossh/default.nix
index e9ad7b260efe..6aad896dc952 100644
--- a/pkgs/tools/security/baboossh/default.nix
+++ b/pkgs/tools/security/baboossh/default.nix
@@ -15,6 +15,25 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-dorIqnJuAS/y9W6gyt65QjwGwx4bJHKLmdqRPzY25yA=";
   };
 
+  # https://github.com/cybiere/baboossh/issues/11
+  postPatch = let
+    py3compat-u-implementation = ''
+      def u(s, encoding="utf8"):
+        if isinstance(s, bytes): return s.decode(encoding)
+        elif isinstance(s, str): return s
+        else: raise TypeError("Expected unicode or bytes, got {!r}".format(s))
+    '';
+  in ''
+    py3compat_fnames=(
+      baboossh/connection.py
+      baboossh/ext_dir/payload_exec.py
+      baboossh/ext_dir/payload_shell.py
+      baboossh/ext_dir/payload_gather.py
+    )
+    substituteInPlace "''${py3compat_fnames[@]}" \
+      --replace "from paramiko.py3compat import u" '${py3compat-u-implementation}'
+  '';
+
   propagatedBuildInputs = with python3.pkgs; [
     cmd2
     tabulate
