From: "novenary" <streetwalkermc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dxvk: fix unbound variable warning in setup_dxvk.sh
Date: Sun, 12 Mar 2023 12:54:04 +0000
Message-ID: <220824.patch.f67a9f0e2794@nixpkgs.nixlore.dev>
In-Reply-To: <220824@nixpkgs.nixlore.dev>
References: <220824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220824/commits/f67a9f0e27948fd2f16e5027c401fee80b1fef64
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/dxvk/setup_dxvk.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/dxvk/setup_dxvk.sh b/pkgs/misc/dxvk/setup_dxvk.sh
index ccd5d54d0892..33734044494b 100644
--- a/pkgs/misc/dxvk/setup_dxvk.sh
+++ b/pkgs/misc/dxvk/setup_dxvk.sh
@@ -42,7 +42,7 @@ usage() {
     exit 1
 }
 
-case "$1" in
+case "${1:-}" in
     uninstall|install)
         action=$1
         shift
