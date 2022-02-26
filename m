From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: update script fixed
Date: Sat, 26 Feb 2022 03:07:31 +0000
Message-ID: <161906.c1051522254@nixpkgs.nixlore.dev>
In-Reply-To: <161906@nixpkgs.nixlore.dev>
References: <161906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161906#issuecomment-1051522254
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/applications/networking/cluster/k3s/update.sh b/pkgs/applications/networking/cluster/k3s/update.sh
index b9d774847d3..0231fd81ae9 100755
--- a/pkgs/applications/networking/cluster/k3s/update.sh
+++ b/pkgs/applications/networking/cluster/k3s/update.sh
@@ -65,7 +65,6 @@ setKV k3sVersion ${K3S_VERSION}
 setKV k3sCommit ${K3S_COMMIT}
 setKV k3sRepoSha256 ${K3S_REPO_SHA256}
 
-setKV k3sVendorSha256 "0000000000000000000000000000000000000000000000000000"
 setKV k3sServerVendorSha256 "0000000000000000000000000000000000000000000000000000"
 
 setKV traefikChartVersion ${TRAEFIK_CHART_VERSION}
@@ -100,14 +99,7 @@ fi
 #         And then collect the vendorSha256 from that. But as this is an internal package.
 #         It wouldn't be pretty. Any other solution?
 #
-# set +e
-# K3S_VENDOR_SHA256=$(nix-build --no-out-link -A k3s 2>&1 >/dev/null | grep "got:" | cut -d':' -f2 | sed 's| ||g')
-# set -e
-# cd - > /dev/null
 
-# if [ -n "${K3S_VENDOR_SHA256:-}" ]; then
-#   setKV k3sVendorSha256 ${K3S_VENDOR_SHA256}
-# else
-#   echo "Update failed. K3S_VENDOR_SHA256 is empty."
-#   exit 1
-# fi
+K3S_VENDOR_SHA256=$(nix-prefetch -I nixpkgs=./. "{ sha256 }: (import ./. {}).k3s.go-modules.overrideAttrs (_: { vendorSha256 = sha256; })")
+
+setKV k3sVendorSha256 ${K3S_VENDOR_SHA256}

```
Untested example but should work as the vendor hash from main package. `nixpkgs=./.` and `import ./.` do need to be adjusted relative to the script directory.

`k3sServerVendorSha256` is a bit harder to do as an internal package though, not sure offhand of the right way use the same method for it.
