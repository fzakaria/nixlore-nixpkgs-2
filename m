From: "Derek Kulinski" <d@kulinski.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove pyzmq<=20.0.0 as it confuses pip with python 3.10
Date: Mon, 09 May 2022 04:05:08 +0000
Message-ID: <172129.patch.93493a599e00@nixpkgs.nixlore.dev>
In-Reply-To: <172129@nixpkgs.nixlore.dev>
References: <172129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172129/commits/93493a599e001e26ba13496136b1a08634a7919c
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/salt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/admin/salt/default.nix b/pkgs/tools/admin/salt/default.nix
index adf6654a77f3..b59bc46e9c2b 100644
--- a/pkgs/tools/admin/salt/default.nix
+++ b/pkgs/tools/admin/salt/default.nix
@@ -57,6 +57,7 @@ python3.pkgs.buildPythonApplication rec {
     # https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=259279
     # https://github.com/saltstack/salt/pull/61163
     substituteInPlace "requirements/zeromq.txt" \
+      --replace 'pyzmq<=20.0.0 ; python_version < "3.6"' "" \
       --replace 'pyzmq>=17.0.0,<22.0.0 ; python_version < "3.9"' 'pyzmq>=17.0.0 ; python_version < "3.9"' \
       --replace 'pyzmq>19.0.2,<22.0.0 ; python_version >= "3.9"' 'pyzmq>19.0.2 ; python_version >= "3.9"'
   '';
