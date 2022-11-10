From: "Robin Townsend" <robin@robin.town>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mautrix-discord: init at unstable-2022-11-04
Date: Thu, 10 Nov 2022 02:07:42 +0000
Message-ID: <200462.patch.8b79b5539ffa@nixpkgs.nixlore.dev>
In-Reply-To: <200462@nixpkgs.nixlore.dev>
References: <200462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200462/commits/8b79b5539ffa6580fbf38426817837ec0cf08fac
X-GitHub-Login: robintown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mautrix-discord is a puppeting Discord bridge for Matrix, similar to mx-puppet-discord. Its main advantage over the latter is that mx-puppet-discord is effectively no longer maintained, so the original maintainer has suggested that users move to this bridge instead.
---
 pkgs/servers/mautrix-discord/default.nix | 28 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/servers/mautrix-discord/default.nix

diff --git a/pkgs/servers/mautrix-discord/default.nix b/pkgs/servers/mautrix-discord/default.nix
new file mode 100644
index 000000000000..e6869c2b4da8
--- /dev/null
+++ b/pkgs/servers/mautrix-discord/default.nix
@@ -0,0 +1,28 @@
+{ lib, buildGoModule, fetchFromGitHub, olm }:
+
+buildGoModule rec {
+  pname = "mautrix-discord";
+  version = "unstable-2022-11-04";
+
+  src = fetchFromGitHub {
+    owner = "mautrix";
+    repo = "discord";
+    rev = "f53975cc91e3c643a722adf0d3e0dfb98d0127a2";
+    hash = "sha256-xUALcN5oQfwC6gmOeygCkOAXJrJzNitBxHRFAKKgFvE=";
+  };
+
+  buildInputs = [ olm ];
+
+  vendorHash = "sha256-yday2mSnPwuhXWkCG4XY7qoBl3DXHcSvzBoZbjgYz/c=";
+
+  ldflags = [ "-s" "-w" ]; # https://github.com/NixOS/nixpkgs/issues/177698
+
+  doCheck = false; # No tests available
+
+  meta = with lib; {
+    homepage = "https://go.mau.fi/mautrix-discord";
+    description = "Matrix to Discord hybrid puppeting/relaybot bridge";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ robin ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb1c702a30d4..67bb09174b81 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8607,6 +8607,8 @@ with pkgs;
 
   matrix-corporal = callPackage ../servers/matrix-corporal { };
 
+  mautrix-discord = callPackage ../servers/mautrix-discord { };
+
   mautrix-facebook = callPackage ../servers/mautrix-facebook { };
 
   mautrix-signal = recurseIntoAttrs (callPackage ../servers/mautrix-signal { });
