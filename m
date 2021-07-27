From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] oil: enable eval unsafe arith
Date: Tue, 27 Jul 2021 12:27:12 +0000
Message-ID: <131676.patch.9e1e81143398@nixpkgs.nixlore.dev>
In-Reply-To: <131676@nixpkgs.nixlore.dev>
References: <131676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131676/commits/9e1e811433986dc913efc32534d9b1b091576be4
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index daacd5f44f2c..321b891c2b62 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1,6 +1,7 @@
 set -eu
 set -o pipefail
 shopt -s inherit_errexit
+shopt -s eval_unsafe_arith || true 2>/dev/null
 
 if [[ -n "${BASH_VERSINFO-}" && "${BASH_VERSINFO-}" -lt 4 ]]; then
     echo "Detected Bash version that isn't supported by Nixpkgs (${BASH_VERSION})"
