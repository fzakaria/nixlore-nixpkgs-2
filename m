From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] WIP mic92's idea
Date: Sat, 27 Jun 2020 10:47:14 +0000
Message-ID: <91662.patch.15ef7ac164a1@nixpkgs.nixlore.dev>
In-Reply-To: <91662@nixpkgs.nixlore.dev>
References: <91662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91662/commits/15ef7ac164a1f302a830042010a4d20e834fe817
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cassandra-driver/default.nix          | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
index c64be97d6f38..939bf122c97f 100644
--- a/pkgs/development/python-modules/cassandra-driver/default.nix
+++ b/pkgs/development/python-modules/cassandra-driver/default.nix
@@ -2,6 +2,7 @@
 , cython
 , eventlet
 , futures
+, iana-etc
 , geomet
 , libev
 , mock
@@ -31,6 +32,14 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ six geomet ]
     ++ lib.optionals (pythonOlder "3.4") [ futures ];
 
+  # Make /etc/protocols accessible to fix socket.getprotobyname('tcp') in sandbox.
+  # Prevents `error: protocol not found`.
+  # See https://github.com/NixOS/nixpkgs/pull/91662#issuecomment-666727467.
+  preCheck = stdenv.lib.optionalString stdenv.isLinux ''
+    export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols
+  '';
+  postCheck = "unset NIX_REDIRECTS";
+
   checkInputs = [ eventlet mock nose pytest pytz pyyaml sure scales gremlinpython gevent twisted ];
 
   # ignore test files which try to do socket.getprotocolname('tcp')
