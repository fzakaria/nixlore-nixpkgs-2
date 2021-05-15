From: "Thibaut Marty" <github@thibautmarty.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tinydns: test more requests
Date: Sat, 15 May 2021 16:31:47 +0000
Message-ID: <123131.patch.fc51deb3f421@nixpkgs.nixlore.dev>
In-Reply-To: <123131@nixpkgs.nixlore.dev>
References: <123131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123131/commits/fc51deb3f4214686061c6d5075196848797e0dfb
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since glibc-2.32, tinydns stopped answering requests after a few
successful one because of its resource limits.
This bug is vicious because testing only one request does not trigger
it. Testing more requests will ensure that a patch will not regress.
---
 nixos/tests/tinydns.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/tinydns.nix b/nixos/tests/tinydns.nix
index b80e3451700a..27b30f1d784b 100644
--- a/nixos/tests/tinydns.nix
+++ b/nixos/tests/tinydns.nix
@@ -21,6 +21,7 @@ import ./make-test-python.nix ({ lib, ...} : {
   testScript = ''
     nameserver.start()
     nameserver.wait_for_unit("tinydns.service")
-    nameserver.succeed("host bla.foo.bar 192.168.1.1 | grep '1\.2\.3\.4'")
+    for loop in range(100):
+        nameserver.succeed("host bla.foo.bar 192.168.1.1 | grep '1\.2\.3\.4'")
   '';
 })
