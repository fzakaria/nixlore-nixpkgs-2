From: "Junji Hashimoto" <junji.hashimoto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Change nix-hash to nix-to-sri
Date: Fri, 27 Aug 2021 08:04:20 +0000
Message-ID: <135874.patch.34e940938de9@nixpkgs.nixlore.dev>
In-Reply-To: <135874@nixpkgs.nixlore.dev>
References: <135874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135874/commits/34e940938de9fdb0c8993841fe7a90f868b12bae
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchvision/prefetch.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torchvision/prefetch.sh b/pkgs/development/python-modules/torchvision/prefetch.sh
index 57d35e591154..caa987d84409 100755
--- a/pkgs/development/python-modules/torchvision/prefetch.sh
+++ b/pkgs/development/python-modules/torchvision/prefetch.sh
@@ -20,12 +20,12 @@ for url_and_key in "${url_and_key_list[@]}"; do
   name=$(echo "$url_and_key" | cut -d' ' -f3)
 
   echo "prefetching ${url}..."
-  hash=$(nix hash to-base64 --type sha256 `nix-prefetch-url "$url" --name "$name"`)
+  hash=$(nix hash to-sri --type sha256 `nix-prefetch-url "$url" --name "$name"`)
 
   echo "    $key = {" >> $hashfile
   echo "      name = \"$name\";" >> $hashfile
   echo "      url = \"$url\";" >> $hashfile
-  echo "      hash = \"sha256-$hash\";" >> $hashfile
+  echo "      hash = \"$hash\";" >> $hashfile
   echo "    };" >> $hashfile
 
   echo
