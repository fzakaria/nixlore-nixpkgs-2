From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeipa: Don't use alias for python-ldap
Date: Tue, 04 Apr 2023 01:39:47 +0000
Message-ID: <224559.patch.0c3231e55654@nixpkgs.nixlore.dev>
In-Reply-To: <224559@nixpkgs.nixlore.dev>
References: <224559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224559/commits/0c3231e556541839a5c3f70a0efd098fe7c2586e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks nixpkgs usage when aliases are disabled.
---
 pkgs/os-specific/linux/freeipa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/freeipa/default.nix b/pkgs/os-specific/linux/freeipa/default.nix
index 27a44463e3d0..c08eb86e6dc1 100644
--- a/pkgs/os-specific/linux/freeipa/default.nix
+++ b/pkgs/os-specific/linux/freeipa/default.nix
@@ -40,7 +40,7 @@ let
 
   pythonInputs = with python3.pkgs; [
     six
-    ldap
+    python-ldap
     dns
     netaddr
     netifaces
