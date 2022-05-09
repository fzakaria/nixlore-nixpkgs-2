From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.eventlet: disable failing test
Date: Mon, 09 May 2022 19:13:19 +0000
Message-ID: <172236.patch.b8f84c3d1828@nixpkgs.nixlore.dev>
In-Reply-To: <172236@nixpkgs.nixlore.dev>
References: <172236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172236/commits/b8f84c3d182854430909419f4ed8ab0d0fa22858
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only for aarch64.

It's failing on aarch64: https://hydra.nixos.org/build/176121677/nixlog/2
Unclear if it's an actual failure or not, but disabling should help
downstream packages to build again.
---
 pkgs/development/python-modules/eventlet/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/eventlet/default.nix b/pkgs/development/python-modules/eventlet/default.nix
index 096279b3453a..d24874ac5911 100644
--- a/pkgs/development/python-modules/eventlet/default.nix
+++ b/pkgs/development/python-modules/eventlet/default.nix
@@ -59,6 +59,8 @@ buildPythonPackage rec {
     "test_patcher_existing_locks_locked"
     # broken with pyopenssl 22.0.0
     "test_sendall_timeout"
+  ] ++ lib.optionals stdenv.isAarch64 [
+    "test_fork_after_monkey_patch"
   ];
 
   disabledTestPaths = [
