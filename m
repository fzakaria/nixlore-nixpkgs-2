From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dig: fix nix run usage
Date: Tue, 29 Aug 2023 08:51:48 +0000
Message-ID: <252099.patch.e3219d175caa@nixpkgs.nixlore.dev>
In-Reply-To: <252099@nixpkgs.nixlore.dev>
References: <252099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252099/commits/e3219d175caae92b7c457ea27f1b01cf4a227759
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix run .#dig -- nixos.org
I think it's nice, given that we have the `dig` attribute already.

(cherry picked from commit 259a2d5108fb984e2bec0934b3a41f2dfd9ba453)
---
 pkgs/top-level/all-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 50cff0a1011fc..b04133c4df57e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25222,7 +25222,11 @@ with pkgs;
 
   bind = callPackage ../servers/dns/bind { };
   dnsutils = bind.dnsutils;
-  dig = bind.dnsutils;
+  dig = bind.dnsutils // {
+    meta = bind.dnsutils.meta // {
+      mainProgram = "dig";
+    };
+  };
 
   bird = callPackage ../servers/bird { };
 
