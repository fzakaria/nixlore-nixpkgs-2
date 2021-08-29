From: "Lara" <lara@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-install-tools: Fix handling of the -I flag
Date: Sun, 29 Aug 2021 20:43:15 +0000
Message-ID: <136124.patch.2f2a8ee8c445@nixpkgs.nixlore.dev>
In-Reply-To: <136124@nixpkgs.nixlore.dev>
References: <136124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136124/commits/2f2a8ee8c44588bc0e985546a299fb49b5c8c836
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit attempts to fix a bug in nixos-install(8) in which the
`-I nixos-config=/path/to/configuration.nix` command line argument gets
ignored. (#131975)

The proposed change alters the handling of the `nixos-config=...` definition as
follows (written in pseudo code):

```
if NIXOS_CONFIG is empty; then
    if `-I nixos-config=/path/to/configuration.nix`; then
        NIXOS_CONFIG=/path/to/configuration.nix
    fi
fi
if NIXOS_CONFIG is empty; then
    NIXOS_CONFIG=$mountPoint/etc/nixos/configuration.nix
fi
```

One open question remains: Which definition of `nixos-config=...` should
take precedence if one would call the script with both `NIXOS_CONFIG=...`
environment variable and `-I nixos-config=...` command line arguments,
i.e.

```
NIXOS_CONFIG=/path/to/configuration.nix nixos-install -I nixos-config=/path/to/other/configuration.nix
```

Resolves #131975
---
 nixos/modules/installer/tools/nixos-install.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index ea9667995e13..67301ee177a1 100644
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -101,6 +101,14 @@ while [[ "$checkPath" != "/" ]]; do
 done
 
 # Get the path of the NixOS configuration file.
+if [[ -z $NIXOS_CONFIG ]]; then
+    for ((i = 0; i < ${#extraBuildFlags[@]}; i++)); do
+        if [[ ${extraBuildFlags[$i]} == nixos-config=*  ]]; then
+            IFS="=" read -r -a arr <<< "${extraBuildFlags[$i]}";
+            NIXOS_CONFIG=${arr[1]};
+        fi;
+    done
+fi
 if [[ -z $NIXOS_CONFIG ]]; then
     NIXOS_CONFIG=$mountPoint/etc/nixos/configuration.nix
 fi
