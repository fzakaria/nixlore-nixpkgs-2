From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/33] lib/systems: fix abi inference for aarch32-linux
Date: Wed, 31 May 2023 16:54:01 +0000
Message-ID: <235230.patch.a3cf66940791@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/a3cf669407915d24ef1f8a874af742dfa55af50d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index a2e3efdeca54..46743822f77f 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -498,6 +498,7 @@ rec {
         else if isLinux parsed || isWindows parsed then
           if isAarch32 parsed then
             if parsed.vendor == vendors.apple then abis.gnu
+            else if isLinux parsed then abis.gnu
             else if lib.versionAtLeast (parsed.cpu.version or "0") "6"
             then abis.gnueabihf
             else abis.gnueabi
