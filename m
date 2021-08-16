From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] collectd: remove virt plugin dependencies that are no longer used
Date: Mon, 16 Aug 2021 20:02:07 +0000
Message-ID: <134352.patch.a064c4d533f8@nixpkgs.nixlore.dev>
In-Reply-To: <134352@nixpkgs.nixlore.dev>
References: <134352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134352/commits/a064c4d533f8490ab5ab99388e154ff3ce0be10b
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/collectd/plugins.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/tools/system/collectd/plugins.nix b/pkgs/tools/system/collectd/plugins.nix
index edda0e8fadfb..ecafa587eddc 100644
--- a/pkgs/tools/system/collectd/plugins.nix
+++ b/pkgs/tools/system/collectd/plugins.nix
@@ -292,11 +292,7 @@ let
     };
     virt = {
       buildInputs = [ libvirt libxml2 yajl ] ++
-        lib.optionals stdenv.isLinux [ lvm2 udev
-          # those might be no longer required when https://github.com/NixOS/nixpkgs/pull/51767
-          # is merged
-          libapparmor numactl libcap_ng
-        ];
+        lib.optionals stdenv.isLinux [ lvm2 udev ];
     };
     vmem = {};
     vserver = {};
