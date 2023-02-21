From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: fix inverted logic around fortify & fortify3 mutual exclusion
Date: Tue, 21 Feb 2023 00:31:19 +0000
Message-ID: <217394.patch.436b0d9e1f3e@nixpkgs.nixlore.dev>
In-Reply-To: <217394@nixpkgs.nixlore.dev>
References: <217394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217394/commits/436b0d9e1f3e7dd74fc5f8726f54b35c1c5eb35f
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/add-hardening.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
index 3a7513a9f013..b1aa01355b13 100644
--- a/pkgs/build-support/cc-wrapper/add-hardening.sh
+++ b/pkgs/build-support/cc-wrapper/add-hardening.sh
@@ -19,7 +19,7 @@ for flag in @hardening_unsupported_flags@; do
 done
 
 # make fortify and fortify3 mutually exclusive
-if [[ -z "${hardeningEnableMap[fortify3]-}" ]]; then
+if [[ -n "${hardeningEnableMap[fortify3]-}" ]]; then
   unset -v "hardeningEnableMap['fortify']"
 fi
 
