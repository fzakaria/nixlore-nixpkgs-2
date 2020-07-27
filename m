From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "nixos: Require networking.hostName to be a valid DNS label"
Date: Mon, 27 Jul 2020 18:32:20 +0000
Message-ID: <94022.patch.87be60db4047@nixpkgs.nixlore.dev>
In-Reply-To: <94022@nixpkgs.nixlore.dev>
References: <94022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94022/commits/87be60db4047ef3c9871c31235285a5d4810e065
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some networks depend on the hostname being a FQDN, and migrating is
not a trivial task. See the tracking issue in #94011, and the PR
containing the reverted commit: #76542

This reverts commit 993baa587c4b82e791686f6ce711bcd4ee8ef933.
---
 nixos/modules/tasks/network-interfaces.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 78d669669499..3258e7e61a35 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -376,20 +376,10 @@ in
 
     networking.hostName = mkOption {
       default = "nixos";
-      # Only allow hostnames without the domain name part (i.e. no FQDNs, see
-      # e.g. "man 5 hostname") and require valid DNS labels (recommended
-      # syntax). Note: We also allow underscores for compatibility/legacy
-      # reasons (as undocumented feature):
-      type = types.strMatching
-        "^$|^[[:alpha:]]([[:alnum:]_-]{0,61}[[:alnum:]])?$";
+      type = types.str;
       description = ''
-        The name of the machine. Leave it empty if you want to obtain it from a
-        DHCP server (if using DHCP). The hostname must be a valid DNS label (see
-        RFC 1035 section 2.3.1: "Preferred name syntax") and as such must not
-        contain the domain part. This means that the hostname must start with a
-        letter, end with a letter or digit, and have as interior characters only
-        letters, digits, and hyphen. The maximum length is 63 characters.
-        Additionally it is recommended to only use lower-case characters.
+        The name of the machine.  Leave it empty if you want to obtain
+        it from a DHCP server (if using DHCP).
       '';
     };
 
