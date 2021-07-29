From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/haskell/package-list: use eval for password command
Date: Thu, 29 Jul 2021 15:55:20 +0000
Message-ID: <131971.patch.370b733b35ba@nixpkgs.nixlore.dev>
In-Reply-To: <131971@nixpkgs.nixlore.dev>
References: <131971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131971/commits/370b733b35ba6e6c7a3dad5d3e461a91cba0f1bb
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows using pipes in the password command which is nice for pass
users when they store extra information in the entry for hackage which
can be filtered out using `pass show <password> | head -n1`.

Open question: Is this even valid or will cabal choke on such a command?
---
 .../scripts/haskell/upload-nixos-package-list-to-hackage.sh     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/haskell/upload-nixos-package-list-to-hackage.sh b/maintainers/scripts/haskell/upload-nixos-package-list-to-hackage.sh
index c49ea68fbfbc..6e863529a217 100755
--- a/maintainers/scripts/haskell/upload-nixos-package-list-to-hackage.sh
+++ b/maintainers/scripts/haskell/upload-nixos-package-list-to-hackage.sh
@@ -18,4 +18,4 @@
 package_list="$(nix-build -A haskell.package-list)/nixos-hackage-packages.csv"
 username=$(grep "^username:" ~/.cabal/config | sed "s/^username: //")
 password_command=$(grep "^password-command:" ~/.cabal/config | sed "s/^password-command: //")
-curl -u "$username:$($password_command)" --digest -H "Content-type: text/csv" -T "$package_list" http://hackage.haskell.org/distro/NixOS/packages.csv
+curl -u "$username:$(eval "$password_command")" --digest -H "Content-type: text/csv" -T "$package_list" http://hackage.haskell.org/distro/NixOS/packages.csv
