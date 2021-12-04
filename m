From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/knot: log systemd unit hardening info
Date: Sat, 04 Dec 2021 01:56:18 +0000
Message-ID: <148543.patch.893f7af236bf@nixpkgs.nixlore.dev>
In-Reply-To: <148543@nixpkgs.nixlore.dev>
References: <148543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148543/commits/893f7af236bf11fba03ef1c21b381d3ccc5df3f7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/knot.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/knot.nix b/nixos/tests/knot.nix
index 22279292f77f..bd6c875b5d86 100644
--- a/nixos/tests/knot.nix
+++ b/nixos/tests/knot.nix
@@ -206,5 +206,7 @@ in {
 
             test(host, "RRSIG", "www.example.com", r"RR set signature is")
             test(host, "DNSKEY", "example.com", r"DNSSEC key is")
+
+    master.log(master.succeed("systemd-analyze security knot.service | grep -v '✓'"))
   '';
 })
