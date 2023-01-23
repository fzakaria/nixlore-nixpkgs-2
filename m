From: "Alok Parlikar" <alok@cobaltspeech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkg-config: prepend added flags
Date: Mon, 23 Jan 2023 23:03:07 +0000
Message-ID: <212326.patch.6a621a21272a@nixpkgs.nixlore.dev>
In-Reply-To: <212326@nixpkgs.nixlore.dev>
References: <212326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212326/commits/6a621a21272a4c266e10a685179f0e6de45dd085
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The go toolchain calls pkg-config using "--" to separate flags and
packages. For example:

pkg-config --cflags -- zlib

This breaks if addFlags are appended. This commit therefore prepends the
addFlags to the command.

(cherry picked from commit 272bb3dfa6bfdc07d0e2ca813bc6963a65206044)
---
 pkgs/build-support/pkg-config-wrapper/pkg-config-wrapper.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/pkg-config-wrapper/pkg-config-wrapper.sh b/pkgs/build-support/pkg-config-wrapper/pkg-config-wrapper.sh
index 1aa14cfeb7cc..1d43c8e162ab 100644
--- a/pkgs/build-support/pkg-config-wrapper/pkg-config-wrapper.sh
+++ b/pkgs/build-support/pkg-config-wrapper/pkg-config-wrapper.sh
@@ -12,7 +12,7 @@ if [ -z "${NIX_PKG_CONFIG_WRAPPER_FLAGS_SET_@suffixSalt@:-}" ]; then
     source @out@/nix-support/add-flags.sh
 fi
 
-set -- "$@" @addFlags@
+set -- @addFlags@ "$@"
 
 if (( ${#role_suffixes[@]} > 0 )); then
     # replace env var with nix-modified one
