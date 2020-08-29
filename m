From: "Jack Kelly" <jack@jackkelly.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ec2-metadata-fetcher: conditionally use IMDSv2 token
Date: Sat, 29 Aug 2020 09:49:05 +0000
Message-ID: <96593.patch.c3bd02734656@nixpkgs.nixlore.dev>
In-Reply-To: <96593@nixpkgs.nixlore.dev>
References: <96593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96593/commits/c3bd0273465654ebad34918519e28ce05ed60f66
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows us to retain OpenStack compatiblity.
---
 nixos/modules/virtualisation/amazon-image.nix |  1 +
 .../virtualisation/ec2-metadata-fetcher.nix   | 23 +++++++++++++++----
 2 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index 44cb60809452..69c83ced8ab0 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -13,6 +13,7 @@ let
   metadataFetcher = import ./ec2-metadata-fetcher.nix {
     targetRoot = "$targetRoot/";
     wgetExtraOptions = "-q";
+    useImdsToken = true;
   };
 in
 
diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.nix b/nixos/modules/virtualisation/ec2-metadata-fetcher.nix
index 424158d9f4bd..d3137dfcf4c3 100644
--- a/nixos/modules/virtualisation/ec2-metadata-fetcher.nix
+++ b/nixos/modules/virtualisation/ec2-metadata-fetcher.nix
@@ -1,14 +1,27 @@
-{ targetRoot, wgetExtraOptions }:
+# Note: This fetcher is used by both ./amazon-image.nix and
+# ./openstack-config.nix, so we need to be compatible with both.
+#
+# More info about OpenStack's IMDS, including version compatibility:
+# https://docs.openstack.org/nova/latest/user/metadata.html#metadata-ec2-format
+{ targetRoot, wgetExtraOptions, useImdsToken ? false }:
+let
+  # Snippet to fetch the IMDS token, used by IMDSv2:
+  # https://aws.amazon.com/blogs/security/defense-in-depth-open-firewalls-reverse-proxies-ssrf-vulnerabilities-ec2-instance-metadata-service/
+  # We construct the PUT request by hand, because wget is busybox wget and can't.
+  fetchImdsToken = ''
+    TOKEN=$(echo -ne 'PUT /latest/api/token HTTP/1.1\r\nHost: 169.254.169.254\r\nX-aws-ec2-metadata-token-ttl-seconds: 60\r\n\r\n' | nc 169.254.169.254 80 | tail -n 1)
+    wgetCmd="wget ${wgetExtraOptions} --header 'X-aws-ec2-metadata-token: $TOKEN'"
+  '';
+in
 ''
-  imds=http://169.254.169.254/2019-10-01
+  imds=http://169.254.169.254/2009-04-04
   metaDir=${targetRoot}etc/ec2-metadata
+  wgetCmd="wget ${wgetExtraOptions}"
   mkdir -m 0755 -p "$metaDir"
 
   echo "getting EC2 instance metadata..."
 
-  # Construct the PUT request by hand, because wget is busybox wget and can't.
-  TOKEN=$(echo -ne 'PUT /latest/api/token HTTP/1.1\r\nHost: 169.254.169.254\r\nX-aws-ec2-metadata-token-ttl-seconds: 60\r\n\r\n' | nc 169.254.169.254 80 | tail -n 1)
-  wgetCmd="wget ${wgetExtraOptions} --header 'X-aws-ec2-metadata-token: $TOKEN'"
+  ${if useImdsToken then fetchImdsToken else ""}
 
   if ! [ -e "$metaDir/ami-manifest-path" ]; then
     $wgetCmd -O "$metaDir/ami-manifest-path" $imds/meta-data/ami-manifest-path
