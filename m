From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] lib/systems/parse: use ELFv2 by default for PPC64 BE
Date: Mon, 25 Jul 2022 11:43:00 +0000
Message-ID: <182807.patch.b147fda6852b@nixpkgs.nixlore.dev>
In-Reply-To: <182807@nixpkgs.nixlore.dev>
References: <182807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182807/commits/b147fda6852b6b6d677a9969324ce57bb7f79657
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 64e3c208a01d..9a0d3b8c2415 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -472,6 +472,8 @@ rec {
             if lib.versionAtLeast (parsed.cpu.version or "0") "6"
             then abis.gnueabihf
             else abis.gnueabi
+          # Default ppc64 BE to ELFv2
+          else if isPower64 parsed && isBigEndian parsed then abis.gnuabielfv2
           else abis.gnu
         else                     abis.unknown;
     };
