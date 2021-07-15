From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/plausible: Add assertion against upstream setting vm.args
Date: Thu, 15 Jul 2021 18:21:52 +0000
Message-ID: <130297.patch.1f99f696bdc0@nixpkgs.nixlore.dev>
In-Reply-To: <130297@nixpkgs.nixlore.dev>
References: <130297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130297/commits/1f99f696bdc0b6e51d57252579fca9c04bb0f300
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/plausible.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
index 32ed7fede64c..b927aea10cf7 100644
--- a/nixos/modules/services/web-apps/plausible.nix
+++ b/nixos/modules/services/web-apps/plausible.nix
@@ -291,8 +291,23 @@ in {
                   '';
                 };
               in
+                # Note that setting `RELEASE_VM_ARGS` replaces the use of
+                # the `vm.args` file provided by the package.
+                # See: https://github.com/NixOS/nixpkgs/pull/130297#issuecomment-881128718
+                # As of writing, Plausible does not provide a `vm.args` file.
+                # In this script we also add an assertion about the absence
+                # of that file, so we notice when it changes.
                 pkgs.runCommand "plausible-vm-args" {} ''
                   set -eu -o pipefail
+
+                  # grep to print all lines that aren't comments, empty, or whitespace.
+                  FOUND_VM_ARG=0
+                  grep -v -E '^(#|$|[[:space:]]+)' "${pkgs.plausible}"/releases/*/vm.args || FOUND_VM_ARG=1
+                  if [ "$FOUND_VM_ARG" -eq 0 ]; then
+                    echo >&2 "Custom vm.args config found, nixpkgs needs to reconsider merging with RELEASE_VM_ARGS!"
+                    exit 1
+                  fi
+
                   IP=$(${erlangAddressTupleCommand})
                   echo "-kernel inet_dist_use_interface \"$IP\"" > "$out"
                 '';
