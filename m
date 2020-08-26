From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/stunnel: Options for client certificates
Date: Wed, 26 Aug 2020 20:24:03 +0000
Message-ID: <96401.patch.8dd3f772ff04@nixpkgs.nixlore.dev>
In-Reply-To: <96401@nixpkgs.nixlore.dev>
References: <96401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96401/commits/8dd3f772ff0473ee8f92be62041b4521ddf207a0
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/stunnel.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/services/networking/stunnel.nix b/nixos/modules/services/networking/stunnel.nix
index ab51bba2f6ac..52dbdb1e10cd 100644
--- a/nixos/modules/services/networking/stunnel.nix
+++ b/nixos/modules/services/networking/stunnel.nix
@@ -73,6 +73,18 @@ let
         default = null;
         description = "If set, stunnel checks if the provided certificate is valid for the given hostname.";
       };
+
+      cert = mkOption {
+        type = with types; nullOr path;
+        default = null;
+        description = "Client's certificate with which it authenticates to the server.";
+      };
+
+      key = mkOption {
+        type = with types; nullOr path;
+        default = null;
+        description = "Client's key with which it authenticates to the server.";
+      };
     };
   };
 
@@ -204,6 +216,8 @@ in
                ${optionalString (v.CAPath != null) "CApath = ${v.CAPath}"}
                ${optionalString (v.CAFile != null) "CAFile = ${v.CAFile}"}
                ${optionalString (v.verifyHostname != null) "checkHost = ${v.verifyHostname}"}
+               ${optionalString (v.cert != null) (assert v.key != null; "cert = ${v.cert}")}
+               ${optionalString (v.key != null) (assert v.cert != null; "key = ${v.key}")}
                OCSPaia = yes
 
              '')
