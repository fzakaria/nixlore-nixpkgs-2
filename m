From: "Jack Kelly" <jack@jackkelly.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ec2-metadata-fetcher: call wget using shell function
Date: Sat, 29 Aug 2020 09:49:07 +0000
Message-ID: <96593.patch.c733138132f9@nixpkgs.nixlore.dev>
In-Reply-To: <96593@nixpkgs.nixlore.dev>
References: <96593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96593/commits/c733138132f905f782dc6bb5181abe57c320d282
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This dodges a mysterious quoting problem that stops requests that use
the IMDSv2 token from parsing properly.
---
 .../virtualisation/ec2-metadata-fetcher.nix   | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.nix b/nixos/modules/virtualisation/ec2-metadata-fetcher.nix
index 9e288e18ff6b..7fbd2ce99dba 100644
--- a/nixos/modules/virtualisation/ec2-metadata-fetcher.nix
+++ b/nixos/modules/virtualisation/ec2-metadata-fetcher.nix
@@ -8,24 +8,30 @@ let
   # Snippet to fetch the IMDS token, used by IMDSv2:
   # https://aws.amazon.com/blogs/security/defense-in-depth-open-firewalls-reverse-proxies-ssrf-vulnerabilities-ec2-instance-metadata-service/
   # We construct the PUT request by hand, because wget is busybox wget and can't.
-  fetchImdsToken = ''
+  wgetCmdWithImdsToken = ''
     TOKEN=$(echo -ne 'PUT /latest/api/token HTTP/1.1\r\nHost: 169.254.169.254\r\nX-aws-ec2-metadata-token-ttl-seconds: 60\r\n\r\n' | nc 169.254.169.254 80 | tail -n 1)
-    wgetCmd="wget ${wgetExtraOptions} --header 'X-aws-ec2-metadata-token: $TOKEN'"
+    function wgetCmd() {
+      wget ${wgetExtraOptions} --header "X-aws-ec2-metadata-token: $TOKEN" "$@";
+    }
+  '';
+  wgetCmdWithoutImdsToken = ''
+    function wgetCmd() {
+      wget ${wgetExtraOptions} "$@";
+    }
   '';
 in
 ''
   imds=http://169.254.169.254/2009-04-04
   metaDir=${targetRoot}etc/ec2-metadata
-  wgetCmd="wget ${wgetExtraOptions}"
   mkdir -m 0755 -p "$metaDir"
 
   echo "getting EC2 instance metadata..."
 
-  ${if useImdsToken then fetchImdsToken else ""}
+  ${if useImdsToken then wgetCmdWithImdsToken else wgetCmdWithoutImdsToken}
 
-  $wgetCmd -O "$metaDir/ami-manifest-path" $imds/meta-data/ami-manifest-path
-  $wgetCmd -O "$metaDir/user-data" $imds/user-data && chmod 600 "$metaDir/user-data"
-  $wgetCmd -O "$metaDir/hostname" $imds/meta-data/hostname
-  $wgetCmd -O "$metaDir/public-ipv4" $imds/meta-data/public-ipv4
-  $wgetCmd -O "$metaDir/public-keys-0-openssh-key" $imds/meta-data/public-keys/0/openssh-key
+  wgetCmd -O "$metaDir/ami-manifest-path" $imds/meta-data/ami-manifest-path
+  wgetCmd -O "$metaDir/user-data" $imds/user-data && chmod 600 "$metaDir/user-data"
+  wgetCmd -O "$metaDir/hostname" $imds/meta-data/hostname
+  wgetCmd -O "$metaDir/public-ipv4" $imds/meta-data/public-ipv4
+  wgetCmd -O "$metaDir/public-keys-0-openssh-key" $imds/meta-data/public-keys/0/openssh-key
 ''
