From: "Bob Blackmon" <Luabee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] abseil-202206 multiple outputs
Date: Wed, 08 Mar 2023 21:34:43 +0000
Message-ID: <220220.patch.e8ce0ea8ef21@nixpkgs.nixlore.dev>
In-Reply-To: <220220@nixpkgs.nixlore.dev>
References: <220220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220220/commits/e8ce0ea8ef218849f03dc8ee268fa58dee840624
X-GitHub-Login: Luabee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/abseil-cpp/202206.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/abseil-cpp/202206.nix b/pkgs/development/libraries/abseil-cpp/202206.nix
index 7ca25f414040..0ae8963e7140 100644
--- a/pkgs/development/libraries/abseil-cpp/202206.nix
+++ b/pkgs/development/libraries/abseil-cpp/202206.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
     rev = "refs/tags/${version}";
     hash = "sha256-Od1FZOOWEXVQsnZBwGjDIExi6LdYtomyL0STR44SsG8=";
   };
+  
+  outputs = [ "out" "dev" ];
 
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}"
