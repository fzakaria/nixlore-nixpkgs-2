From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cassandra-driver: disable python2.7 as upstream dropped support
Date: Fri, 11 Sep 2020 11:28:45 +0000
Message-ID: <97760.patch.b19cf5e922e2@nixpkgs.nixlore.dev>
In-Reply-To: <97760@nixpkgs.nixlore.dev>
References: <97760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97760/commits/b19cf5e922e2be190d35792034df47e7ad59f0ff
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cassandra-driver/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
index ecb1edf5958a..228161813fe7 100644
--- a/pkgs/development/python-modules/cassandra-driver/default.nix
+++ b/pkgs/development/python-modules/cassandra-driver/default.nix
@@ -29,6 +29,8 @@ buildPythonPackage rec {
 
   checkInputs = [ eventlet mock nose pytest pytz pyyaml sure ];
 
+  disabled = python.isPy2;
+
   # ignore test files which try to do socket.getprotocolname('tcp')
   # as it fails in sandbox mode due to lack of a /etc/protocols file
   checkPhase = ''
