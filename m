From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] util-linux: improve enableSystemd guard for musl builds
Date: Fri, 27 May 2022 12:11:53 +0000
Message-ID: <174921.patch.2033304a4867@nixpkgs.nixlore.dev>
In-Reply-To: <174921@nixpkgs.nixlore.dev>
References: <174921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174921/commits/2033304a486717d4dcd6c91ebdcc5f944df5ae9f
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/util-linux/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
index 51eb20ecacdf..ac122d036489 100644
--- a/pkgs/os-specific/linux/util-linux/default.nix
+++ b/pkgs/os-specific/linux/util-linux/default.nix
@@ -5,7 +5,7 @@
 , ncurses
 , pamSupport ? true
 , pam
-, systemdSupport ? stdenv.isLinux && !stdenv.hostPlatform.isStatic
+, systemdSupport ? stdenv.isLinux && !stdenv.hostPlatform.isStatic && !stdenv.hostPlatform.isMusl
 , systemd
 , nlsSupport ? true
 }:
