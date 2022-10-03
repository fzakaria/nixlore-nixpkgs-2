From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ntfy-sh: set version number and strip binary
Date: Mon, 03 Oct 2022 15:22:40 +0000
Message-ID: <194238.patch.77b091095252@nixpkgs.nixlore.dev>
In-Reply-To: <194238@nixpkgs.nixlore.dev>
References: <194238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194238/commits/77b0910952525d5768cffd0ee8d33e791e280e68
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ntfy-sh/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/ntfy-sh/default.nix b/pkgs/tools/misc/ntfy-sh/default.nix
index 82e4c5272057..3038cc6abc78 100644
--- a/pkgs/tools/misc/ntfy-sh/default.nix
+++ b/pkgs/tools/misc/ntfy-sh/default.nix
@@ -21,6 +21,8 @@ buildGoModule rec {
 
   doCheck = false;
 
+  ldflags = [ "-s" "-w" "-X main.version=${version}" ];
+
   nativeBuildInputs = [
     debianutils
     mkdocs
