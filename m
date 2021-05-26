From: "Tobias Bergkvist" <tobias@bergkv.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/49] make-c-wrapper: Fix typo in generated code documentation
Date: Wed, 26 May 2021 23:50:14 +0000
Message-ID: <124556.patch.eef4fa82c169@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556/commits/eef4fa82c169d00b0b05f1c3ac2b1081b968c9e7
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/make-c-wrapper.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/make-c-wrapper.sh b/pkgs/build-support/setup-hooks/make-c-wrapper.sh
index 2c67d9ab16e6..6f024b3356c3 100644
--- a/pkgs/build-support/setup-hooks/make-c-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-c-wrapper.sh
@@ -50,7 +50,7 @@ for ((n = 1; n < ${#args[*]}; n += 1)); do
         escape_string_literal "${args[$((n + 1))]}"
         key="${result}"
         printf "%s\n" "    unsetenv(\"$key\");"
-        docs="${docs:+$docs$'\n'}unsetenv(\"${key}=${value}\", 0);"
+        docs="${docs:+$docs$'\n'}unsetenv(\"${key}=${value}\");"
         n=$((n + 1))
     elif [[ "$p" == "--argv0" ]]; then
         escape_string_literal "${args[$((n + 1))]}"
