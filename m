From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx: Fix off-by-one in DNS resolver heap write
Date: Tue, 25 May 2021 22:17:17 +0000
Message-ID: <124433.patch.039c2ab9a747@nixpkgs.nixlore.dev>
In-Reply-To: <124433@nixpkgs.nixlore.dev>
References: <124433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124433/commits/039c2ab9a7476ff37c7cb348ce1eac2bdfbbbed1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting from oss-security:

An off-by-one error in ngx_resolver_copy() while processing DNS
responses allows a network attacker to write a dot character ('.', 0x2E)
 out of bounds in a heap allocated buffer. The vulnerability can be
triggered by a DNS response in reply to a DNS request from nginx when
the resolver primitive is configured. A specially crafted packet allows
overwriting the least significant byte of next heap chunk metadata with
0x2E. A network attacker capable of providing DNS responses to a nginx
server can achieve Denial-of-Service and likely remote code execution.
Due to the lack of DNS spoofing mitigations in nginx and the fact that
the vulnerable function is called before checking the DNS Transaction
ID, remote attackers might be able to exploit this vulnerability by
flooding the victim server with poisoned DNS responses in a feasible
amount of time.

https://www.openwall.com/lists/oss-security/2021/05/25/5
https://mailman.nginx.org/pipermail/nginx-announce/2021/000300.html

Fixes: CVE-2021-23017
---
 pkgs/servers/http/nginx/generic.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 6ec5b0a78510..dc5092a46147 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -116,6 +116,14 @@ stdenv.mkDerivation {
       '';
     })
     ./nix-skip-check-logs-path.patch
+    (fetchpatch {
+      # http://mailman.nginx.org/pipermail/nginx-announce/2021/000300.html
+      # https://www.openwall.com/lists/oss-security/2021/05/25/5
+      name = "CVE-2021-23017.patch";
+      url = "https://nginx.org/download/patch.2021.resolver.txt";
+      sha256 = "1npdjifgqxkd57iqhf96jiq4lw83nxpb1dk4h5iniawbx4s2ddpc";
+      extraPrefix = "";
+    })
   ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     (fetchpatch {
       url = "https://raw.githubusercontent.com/openwrt/packages/master/net/nginx/patches/102-sizeof_test_fix.patch";
