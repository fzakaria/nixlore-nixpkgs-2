From: "Charlotte Van Petegem" <charlotte@vanpetegem.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: Don't pass `--impure` to realization when building flake remotely and impurely
Date: Wed, 05 Jan 2022 09:59:16 +0000
Message-ID: <153583.patch.cc24ae89dbc1@nixpkgs.nixlore.dev>
In-Reply-To: <153583@nixpkgs.nixlore.dev>
References: <153583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153583/commits/cc24ae89dbc1a3a8a56d345d9e4662877c5c780c
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work and it's not required for building.
---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index bfe03ecc5d8d..5f950eb8b76b 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -247,6 +247,8 @@ nixFlakeBuild() {
                 local k="$1"; shift 1
                 evalArgs+=("$i" "$j" "$k")
                 ;;
+              --impure) # We don't want this in buildArgs, it's only needed at evaluation time, and unsupported during realisation
+                ;;
               *)
                 buildArgs+=("$i")
                 ;;
