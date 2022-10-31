From: "Vladimir Serov" <me@cab404.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.dbus-next: Ignore tcp_connection_with_forwarding test
Date: Mon, 31 Oct 2022 12:01:43 +0000
Message-ID: <198778.patch.eac1f414ebbf@nixpkgs.nixlore.dev>
In-Reply-To: <198778@nixpkgs.nixlore.dev>
References: <198778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198778/commits/eac1f414ebbf908b6a75a765f456fa7ccd1e8d16
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #197408

Co-authored-by: @SFrijters
(cherry picked from commit 78c370aed744d6943162bfbe60e239278e337b1a)
---
 pkgs/development/python-modules/dbus-next/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dbus-next/default.nix b/pkgs/development/python-modules/dbus-next/default.nix
index 8406a862f56e..ebca00fe3be1 100644
--- a/pkgs/development/python-modules/dbus-next/default.nix
+++ b/pkgs/development/python-modules/dbus-next/default.nix
@@ -26,10 +26,12 @@ buildPythonPackage rec {
   ];
 
   # test_peer_interface hits a timeout
+  # test_tcp_connection_with_forwarding fails due to dbus
+  # creating unix socket anyway on v1.14.4
   checkPhase = ''
     dbus-run-session --config-file=${dbus.daemon}/share/dbus-1/session.conf \
       ${python.interpreter} -m pytest -sv --cov=dbus_next \
-      -k "not test_peer_interface"
+      -k "not test_peer_interface and not test_tcp_connection_with_forwarding"
   '';
 
   meta = with lib; {
