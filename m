From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] containerpilot: add meta information
Date: Wed, 20 Jan 2021 14:52:53 +0000
Message-ID: <110177.patch.f139efa410e0@nixpkgs.nixlore.dev>
In-Reply-To: <110177@nixpkgs.nixlore.dev>
References: <110177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110177/commits/f139efa410e0b6739ac209083d2928ca0a5b09ba
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/containerpilot/default.nix         | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/networking/cluster/containerpilot/default.nix b/pkgs/applications/networking/cluster/containerpilot/default.nix
index 4a7ba1002e82..1955f8e93d66 100644
--- a/pkgs/applications/networking/cluster/containerpilot/default.nix
+++ b/pkgs/applications/networking/cluster/containerpilot/default.nix
@@ -10,4 +10,12 @@ buildGoPackage rec {
   };
   goPackagePath = "github.com/joyent/${pname}";
   goDeps = ./deps.nix;
+
+  meta = with lib; {
+    homepage = "https://www.joyent.com/containerpilot";
+    description = "An application centric micro-orchestrator.";
+    platforms = platforms.unix;
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ cpcloud ];
+  };
 }
