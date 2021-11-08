From: "Bas van Dijk" <bas@van.dijk.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/tinydns.nix: test a few more queries
Date: Mon, 08 Nov 2021 17:34:04 +0000
Message-ID: <145093.patch.b0a18479993f@nixpkgs.nixlore.dev>
In-Reply-To: <145093@nixpkgs.nixlore.dev>
References: <145093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145093/commits/b0a18479993fc7d504f96c5d00cdcca586f6c044
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/tinydns.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/tinydns.nix b/nixos/tests/tinydns.nix
index 3e3b682f2b91..124508bc004b 100644
--- a/nixos/tests/tinydns.nix
+++ b/nixos/tests/tinydns.nix
@@ -31,7 +31,7 @@ import ./make-test-python.nix ({ lib, ...} : {
     # it fails on the 10th iteration.
     nameserver.succeed(
         """
-          for i in {1..15}; do
+          for i in {1..100}; do
             host bla.foo.bar 192.168.1.1 | grep '1\.2\.3\.4'
           done
         """
