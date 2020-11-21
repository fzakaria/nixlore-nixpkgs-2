From: "Jack Kelly" <jack@jackkelly.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openstack-metadata-fetcher: stop lying in log message
Date: Sat, 21 Nov 2020 05:35:57 +0000
Message-ID: <104456.patch.f8c302781271@nixpkgs.nixlore.dev>
In-Reply-To: <104456@nixpkgs.nixlore.dev>
References: <104456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104456/commits/f8c3027812718db56b0cbdad137881f44bc1264a
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/openstack-metadata-fetcher.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/openstack-metadata-fetcher.nix b/nixos/modules/virtualisation/openstack-metadata-fetcher.nix
index b531787c31a2..b8f78efb98ab 100644
--- a/nixos/modules/virtualisation/openstack-metadata-fetcher.nix
+++ b/nixos/modules/virtualisation/openstack-metadata-fetcher.nix
@@ -3,7 +3,7 @@
   metaDir=${targetRoot}etc/ec2-metadata
   mkdir -m 0755 -p "$metaDir"
 
-  echo "getting EC2 instance metadata..."
+  echo "getting instance metadata..."
 
   if ! [ -e "$metaDir/ami-manifest-path" ]; then
     wget ${wgetExtraOptions} -O "$metaDir/ami-manifest-path" http://169.254.169.254/1.0/meta-data/ami-manifest-path
