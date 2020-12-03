From: "Alex Brandt" <alunduil@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/strings: fix examples for enableFeatureAs
Date: Thu, 03 Dec 2020 18:51:45 +0000
Message-ID: <105816.patch.2697a777e7a3@nixpkgs.nixlore.dev>
In-Reply-To: <105816@nixpkgs.nixlore.dev>
References: <105816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105816/commits/2697a777e7a34f94f02017c47fa73104d7efcdd5
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The As was missing in the examples on this library function.  This will
ensure the examples refer to the function they document.
---
 lib/strings.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index fbb48dec92af..2fd8479290d2 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -569,9 +569,9 @@ rec {
      standard GNU Autoconf scripts.
 
      Example:
-       enableFeature true "shared" "foo"
+       enableFeatureAs true "shared" "foo"
        => "--enable-shared=foo"
-       enableFeature false "shared" (throw "ignored")
+       enableFeatureAs false "shared" (throw "ignored")
        => "--disable-shared"
   */
   enableFeatureAs = enable: feat: value: enableFeature enable feat + optionalString enable "=${value}";
