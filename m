From: "mdarocha" <git@mdarocha.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dotnet-sdk: update.sh - fail if determining a nuget hash fails
Date: Thu, 27 Jul 2023 20:03:04 +0000
Message-ID: <245780.patch.c4e4ed5cf8fa@nixpkgs.nixlore.dev>
In-Reply-To: <245780@nixpkgs.nixlore.dev>
References: <245780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245780/commits/c4e4ed5cf8fafd3a78a3562e2e67e6f51225ed72
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f79c73c2ca8b4d01c78eb1448bd85e9c12405ad8)
---
 pkgs/development/compilers/dotnet/update.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
index 617dfa743327..f42272c51fc9 100755
--- a/pkgs/development/compilers/dotnet/update.sh
+++ b/pkgs/development/compilers/dotnet/update.sh
@@ -64,6 +64,11 @@ generate_package_list() {
         local url hash
         url="${nuget_url}${pkg,,}/${version,,}/${pkg,,}.${version,,}.nupkg"
         hash="$(nix-prefetch-url "$url")"
+        if [[ -z "$hash" ]]; then
+            echo "Failed to fetch hash for $url" >&2
+            exit 1
+        fi
+
         echo "      (fetchNuGet { pname = \"${pkg}\"; version = \"${version}\"; sha256 = \"${hash}\"; })"
     done
 }
