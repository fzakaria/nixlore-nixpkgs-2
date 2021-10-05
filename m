From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/79] nixos/tests/containers-next: fix handling of underscores in container names in kresd test
Date: Tue, 05 Oct 2021 19:47:32 +0000
Message-ID: <140669.patch.08b30c79151e@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/08b30c79151e88ea334249df06a9f5829912b5af
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Linus Heckemann <git@sphalerite.org>
---
 nixos/tests/containers-next/machined-hostnames-to-dns.lua | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/containers-next/machined-hostnames-to-dns.lua b/nixos/tests/containers-next/machined-hostnames-to-dns.lua
index 3e7dac0f9b1d..514e0bfc6776 100644
--- a/nixos/tests/containers-next/machined-hostnames-to-dns.lua
+++ b/nixos/tests/containers-next/machined-hostnames-to-dns.lua
@@ -6,6 +6,7 @@ local function nspawn_to_dns(state, req)
   local qry = req:current()
 
   local name = string.gmatch(kres.dname2str(qry.sname), "[^\\.]+")()
+  name = string.gsub(name, "-", "_2d")
   local dns_query_msg = ldbus.message.new_method_call(
     'org.freedesktop.machine1',
     '/org/freedesktop/machine1/machine/' .. name,
