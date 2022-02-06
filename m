From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openresty: default more explicitly to no modules
Date: Sun, 06 Feb 2022 08:27:50 +0000
Message-ID: <158333.patch.14736a33cdd2@nixpkgs.nixlore.dev>
In-Reply-To: <158333@nixpkgs.nixlore.dev>
References: <158333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158333/commits/14736a33cdd2363be86cd71a0eed76318a539eb1
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set modules explicitly for the openresty package. Otherwise, the use of
`callPackage ../nginx/generic.nix` will take 'modules' from the
top-level, which may include a 'modules' variable set in an overlay...
which can lead to some nicely confusing error messages.

Fixes #158324
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f34c38a6766f..e799ce5aecdd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21548,6 +21548,7 @@ with pkgs;
 
   openresty = callPackage ../servers/http/openresty {
     withPerl = false;
+    modules = [];
   };
 
   opensmtpd = callPackage ../servers/mail/opensmtpd { };
